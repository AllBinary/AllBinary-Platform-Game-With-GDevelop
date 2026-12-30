-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDTiledScene

def jfields (this : JV) : JM JV := do
    JR.setField this "maps" (<- JR.new "HashMap" #[])
    JR.setField this "atlas" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "frame" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "lastIndex" (JR.asI (JV.int (-1)))
    JR.setField this "lastMode" (JV.str "")
    JR.setField this "lastFile" (JV.str "")
    JR.setField this "lastFrame" (JR.asI (JV.int (-1)))
    JR.setField this "file" (JV.str "")
    JR.setField this "mode" (JV.str "")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDTiledScene" "EMPTY" (<- JR.new "GDTiledScene" #[])
    pure JV.null


def m_add_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_texture : JV := (JR.arg jargs 1)
    let mut l_w : JV := (JR.asI (JR.arg jargs 2))
    let mut l_h : JV := (JR.asI (JR.arg jargs 3))
    let mut l_tileSize : JV := (JR.asI (JR.arg jargs 4))
    let mut l_animated : JV := (JR.arg jargs 5)
    let mut l_layers : JV := (JR.arg jargs 6)
    if JR.truth (<- JR.eq (<- JR.alen (<- JR.getField this "atlas")) (JV.int 0)) then
        let mut l_source : JV := (<- JR.callStatic "GDWorldImage" "load_1" #[l_texture])
        JR.setField this "stride" (JR.asI (<- JR.call l_source "getWidth_0" #[]))
        JR.setField this "atlas" (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.getField this "stride") (<- JR.call l_source "getHeight_0" #[]))])
        let _ := (<- JR.call l_source "getRGB_7" #[(<- JR.getField this "atlas"), (JV.int 0), (<- JR.getField this "stride"), (JV.int 0), (JV.int 0), (<- JR.getField this "stride"), (<- JR.call l_source "getHeight_0" #[])])
        JR.setField this "width" (JR.asI l_w)
        JR.setField this "height" (JR.asI l_h)
        JR.setField this "frame" (<- JR.newArray "I" 1 #[(<- JR.mul l_w l_h)])
        pure ()
    if JR.truth (<- JR.cor (<- JR.ne (<- JR.getField this "width") l_w) (do pure (<- JR.ne (<- JR.getField this "height") l_h))) then
        throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Inconsistent map size ") l_file)])
    let _ := (<- JR.call (<- JR.getField this "maps") "put_2" #[l_file, (<- JR.new "GDTiledScene_MapData" #[l_tileSize, l_animated, l_layers])])
    pure JV.null


def m_update_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_milliseconds : JV := (JR.asJ (JR.arg jargs 1))
    let mut l_map : JV := (<- JR.call (<- JR.getField this "maps") "get_1" #[(<- JR.getField this "file")])
    if JR.truth (<- JR.eq l_map JV.null) then
        throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Unknown Tiled map ") (<- JR.getField this "file"))])
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.getField l_map "animated") (do pure (<- JR.gt (<- JR.getField this "speed") (JV.double 0.0)))) (do pure (<- JR.gt (<- JR.getField this "fps") (JV.double 0.0)))) then
        JR.setField this "elapsed" (JR.castLike (<- JR.getField this "elapsed") (<- JR.add (<- JR.getField this "elapsed") (<- JR.mul (<- JR.mul (<- JR.mul (JR.toD l_milliseconds) (JV.double 0.001)) (<- JR.getField this "fps")) (<- JR.getField this "speed"))))
        let mut l_frames : JV := (JR.asI (JR.toI (<- JR.getField this "elapsed")))
        JR.setField this "tick" (JR.castLike (<- JR.getField this "tick") (<- JR.add (<- JR.getField this "tick") l_frames))
        JR.setField this "elapsed" (JR.castLike (<- JR.getField this "elapsed") (<- JR.sub (<- JR.getField this "elapsed") (JR.toD l_frames)))
        pure ()
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.getField this "tick") (<- JR.getField this "lastFrame")) (do pure (<- JR.eq (<- JR.getField this "index") (<- JR.getField this "lastIndex")))) (do pure (<- JR.call (<- JR.getField this "mode") "equals_1" #[(<- JR.getField this "lastMode")]))) (do pure (<- JR.call (<- JR.getField this "file") "equals_1" #[(<- JR.getField this "lastFile")]))) then
        return JV.null
    let _ := (<- JR.callStatic "Arrays" "fill_2" #[(<- JR.getField this "frame"), (JV.int 0)])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor2 := true
        repeat
            if !jfor2 then
                l_i := (JR.inc l_i)
                pure ()
            jfor2 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField l_map "layers")))) then break
            let mut l_layer : JV := (<- JR.aget (<- JR.getField l_map "layers") l_i)
            if JR.truth (<- JR.cond (<- JR.call (JV.str "index") "equals_1" #[(<- JR.getField this "mode")]) (do pure (<- JR.ne l_i (<- JR.getField this "index"))) (do pure (<- JR.cand (<- JR.call (JV.str "visible") "equals_1" #[(<- JR.getField this "mode")]) (do pure (<- JR.eq (<- JR.aget l_layer (JV.int 0)) (JV.int 0)))))) then
                continue
            let mut l_size : JV := (JR.asI (<- JR.getField l_map "tileSize"))
            let mut l_offset : JV := (JR.asI (JV.int 1))
            repeat
                if !(JR.truth (<- JR.lt l_offset (<- JR.alen l_layer))) then break
                let jtemp1 : JV := l_offset
                l_offset := (JR.inc jtemp1)
                let mut l_x : JV := (JR.asI (<- JR.aget l_layer jtemp1))
                let jtemp2 : JV := l_offset
                l_offset := (JR.inc jtemp2)
                let mut l_y : JV := (JR.asI (<- JR.aget l_layer jtemp2))
                let jtemp3 : JV := l_offset
                l_offset := (JR.inc jtemp3)
                let mut l_flags : JV := (JR.asI (<- JR.aget l_layer jtemp3))
                let jtemp4 : JV := l_offset
                l_offset := (JR.inc jtemp4)
                let mut l_count : JV := (JR.asI (<- JR.aget l_layer jtemp4))
                let mut l_sample : JV := (JR.asI (<- JR.add l_offset (<- JR.mul (<- JR.callStatic "Math" "floorMod_2" #[(<- JR.getField this "tick"), l_count]) (JV.int 2))))
                let mut l_u : JV := (JR.asI (<- JR.aget l_layer l_sample))
                let mut l_v : JV := (JR.asI (<- JR.aget l_layer (<- JR.add l_sample (JV.int 1))))
                l_offset := (JR.castLike l_offset (<- JR.add l_offset (<- JR.mul l_count (JV.int 2))))
                if true then
                    let mut l_dy : JV := (JR.asI (JV.int 0))
                    let mut jfor3 := true
                    repeat
                        if !jfor3 then
                            l_dy := (JR.inc l_dy)
                            pure ()
                        jfor3 := false
                        if !(JR.truth (<- JR.lt l_dy l_size)) then break
                        if JR.truth (<- JR.cor (<- JR.lt (<- JR.add l_y l_dy) (JV.int 0)) (do pure (<- JR.ge (<- JR.add l_y l_dy) (<- JR.getField this "height")))) then
                            continue
                        let mut l_iy : JV := (JR.asI (<- JR.cond (<- JR.eq ((<- JR.band l_flags (JV.int 2))) (JV.int 0)) (do pure l_dy) (do pure (<- JR.sub (<- JR.sub l_size (JV.int 1)) l_dy))))
                        if true then
                            let mut l_dx : JV := (JR.asI (JV.int 0))
                            let mut jfor4 := true
                            repeat
                                if !jfor4 then
                                    l_dx := (JR.inc l_dx)
                                    pure ()
                                jfor4 := false
                                if !(JR.truth (<- JR.lt l_dx l_size)) then break
                                if JR.truth (<- JR.cor (<- JR.lt (<- JR.add l_x l_dx) (JV.int 0)) (do pure (<- JR.ge (<- JR.add l_x l_dx) (<- JR.getField this "width")))) then
                                    continue
                                let mut l_ix : JV := (JR.asI (<- JR.cond (<- JR.eq ((<- JR.band l_flags (JV.int 4))) (JV.int 0)) (do pure l_dx) (do pure (<- JR.sub (<- JR.sub l_size (JV.int 1)) l_dx))))
                                let mut l_pixel : JV := (JR.asI (<- JR.cond (<- JR.eq ((<- JR.band l_flags (JV.int 1))) (JV.int 0)) (do pure (<- JR.aget (<- JR.getField this "atlas") (<- JR.add (<- JR.add (<- JR.mul ((<- JR.add l_v l_iy)) (<- JR.getField this "stride")) l_u) l_ix))) (do pure (<- JR.aget (<- JR.getField this "atlas") (<- JR.add (<- JR.add (<- JR.mul ((<- JR.add l_v l_ix)) (<- JR.getField this "stride")) l_u) l_iy)))))
                                if JR.truth (<- JR.ne (<- JR.ushr l_pixel (JV.int 24)) (JV.int 0)) then
                                    JR.aset (<- JR.getField this "frame") (<- JR.add (<- JR.add (<- JR.mul ((<- JR.add l_y l_dy)) (<- JR.getField this "width")) l_x) l_dx) (JR.asI l_pixel)
                                    pure ()
                                pure ()
                            pure ()
                        pure ()
                    pure ()
                pure ()
            pure ()
        pure ()
    JR.setField this "lastFrame" (JR.asI (<- JR.getField this "tick"))
    JR.setField this "lastIndex" (JR.asI (<- JR.getField this "index"))
    JR.setField this "lastMode" (<- JR.getField this "mode")
    JR.setField this "lastFile" (<- JR.getField this "file")
    let _ := (<- JR.call l_image "setFrame_1" #[(<- JR.getField this "frame")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_mode : JV := (JR.arg jargs 1)
    let mut l_index : JV := (JR.asI (JR.arg jargs 2))
    let mut l_fps : JV := (JR.asD (JR.arg jargs 3))
    let mut l_speed : JV := (JR.asD (JR.arg jargs 4))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "file" l_file
    JR.setField this "mode" l_mode
    JR.setField this "index" (JR.asI l_index)
    JR.setField this "fps" (JR.asD l_fps)
    JR.setField this "speed" (JR.asD l_speed)
    pure this

initialize JR.registerClass {
    name := "GDTiledScene",
    javaName := "org.allbinary.game.layer.GDTiledScene",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("maps", JV.null), ("atlas", JV.null), ("frame", JV.null), ("stride", (JV.int 0)), ("width", (JV.int 0)), ("height", (JV.int 0)), ("fps", (JV.double 0.0)), ("elapsed", (JV.double 0.0)), ("lastIndex", (JV.int 0)), ("lastMode", JV.null), ("lastFile", JV.null), ("lastFrame", (JV.int 0)), ("tick", (JV.int 0)), ("file", JV.null), ("mode", JV.null), ("index", (JV.int 0)), ("speed", (JV.double 0.0))],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("add_7", #["String", "String", "int", "int", "int", "boolean", "StringArr"], false, m_add_7), 
        ("update_2", #["GDWorldImage", "long"], false, m_update_2), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_5", #["String", "String", "int", "double", "double"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDTiledScene


namespace jclass_GDTiledScene_MapData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tileSize : JV := (JR.asI (JR.arg jargs 0))
    let mut l_animated : JV := (JR.arg jargs 1)
    let mut l_layers : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "tileSize" (JR.asI l_tileSize)
    JR.setField this "animated" l_animated
    JR.setField this "layers" (<- JR.newArray "I" 2 #[(<- JR.alen l_layers)])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_layers))) then break
            let mut l_tokens : JV := (<- JR.call (<- JR.aget l_layers l_i) "split_1" #[(JV.str ",")])
            JR.aset (<- JR.getField this "layers") l_i (<- JR.newArray "I" 1 #[(<- JR.alen l_tokens)])
            if true then
                let mut l_k : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_k (<- JR.alen l_tokens))) then break
                    JR.aset (<- JR.aget (<- JR.getField this "layers") l_i) l_k (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.aget l_tokens l_k)])
                    l_k := (JR.inc l_k)
                    pure ()
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDTiledScene_MapData",
    javaName := "org.allbinary.game.layer.GDTiledScene$MapData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("layers", JV.null), ("animated", (JV.bool false)), ("tileSize", (JV.int 0))],
    statics := #[],
    methods := #[
        ("jinit_3", #["int", "boolean", "StringArr"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDTiledScene_MapData


