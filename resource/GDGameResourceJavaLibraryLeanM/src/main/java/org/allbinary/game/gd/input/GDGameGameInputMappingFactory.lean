-- Generated Code Do Not Modify
-- package org.allbinary.game.gd.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameGameInputMappingFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "gameInputMappingArray" (<- JR.newArray "L" 1 #[(JV.int 7)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDGameGameInputMappingFactory" "SINGLETON" (<- JR.new "GDGameGameInputMappingFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDGameGameInputMappingFactory" "SINGLETON")


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "gameInputMappingArray")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_gameKeyFactory : JV := (<- JR.callStatic "GameKeyFactory" "getInstance_0" #[])
    JR.aset (<- JR.getField this "gameInputMappingArray") (JV.int 0) (<- JR.new "GameInputMapping" #[(JV.str "Fire"), (<- JR.getField l_gameKeyFactory "KEY_NUM1")])
    JR.aset (<- JR.getField this "gameInputMappingArray") (JV.int 1) (<- JR.new "GameInputMapping" #[(JV.str "Up"), (<- JR.getField l_gameKeyFactory "UP")])
    JR.aset (<- JR.getField this "gameInputMappingArray") (JV.int 2) (<- JR.new "GameInputMapping" #[(JV.str "Left"), (<- JR.getField l_gameKeyFactory "LEFT")])
    JR.aset (<- JR.getField this "gameInputMappingArray") (JV.int 3) (<- JR.new "GameInputMapping" #[(JV.str "Right"), (<- JR.getField l_gameKeyFactory "RIGHT")])
    JR.aset (<- JR.getField this "gameInputMappingArray") (JV.int 4) (<- JR.new "GameInputMapping" #[(JV.str "Down"), (<- JR.getField l_gameKeyFactory "DOWN")])
    JR.aset (<- JR.getField this "gameInputMappingArray") (JV.int 5) (<- JR.new "GameInputMapping" #[(JV.str "Zoom Out"), (<- JR.getField l_gameKeyFactory "KEY_NUM3")])
    JR.aset (<- JR.getField this "gameInputMappingArray") (JV.int 6) (<- JR.new "GameInputMapping" #[(JV.str "Zoom In"), (<- JR.getField l_gameKeyFactory "KEY_NUM0")])
    pure this

initialize JR.registerClass {
    name := "GDGameGameInputMappingFactory",
    javaName := "org.allbinary.game.gd.input.GDGameGameInputMappingFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("gameInputMappingArray", JV.null)],
    statics := #[("SINGLETON", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("get_0", #[], false, m_get_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameGameInputMappingFactory


