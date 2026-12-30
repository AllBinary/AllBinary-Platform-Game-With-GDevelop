-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDObjectFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "SPRITE" (JV.str "Sprite")
    JR.setField this "TILE_MAP" (JV.str "TileMap::TileMap")
    JR.setField this "PARTICLE_SYSTEM_PARTICLE_EMITTER" (JV.str "ParticleSystem::ParticleEmitter")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDObjectFactory" "instance" (<- JR.new "GDObjectFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDObjectFactory" "instance")


def m_create_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    let mut l_type : JV := (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "TYPE")])
    if JR.truth (<- JR.eq (<- JR.call l_type "compareTo_1" #[(<- JR.getField this "SPRITE")]) (JV.int 0)) then
        return (<- JR.new "GDSpriteObject" #[(<- JR.getField this "SPRITE"), l_jsonObject])
    else
        if JR.truth (<- JR.eq (<- JR.call l_type "compareTo_1" #[(<- JR.getField this "PARTICLE_SYSTEM_PARTICLE_EMITTER")]) (JV.int 0)) then
            return (<- JR.new "GDParticleSystemParticleEmitterObject" #[(<- JR.getField this "PARTICLE_SYSTEM_PARTICLE_EMITTER"), l_jsonObject])
        else
            if JR.truth (<- JR.eq (<- JR.call l_type "compareTo_1" #[(<- JR.getField this "TILE_MAP")]) (JV.int 0)) then
                return (<- JR.new "GDTileMapObject" #[(<- JR.getField this "TILE_MAP"), l_jsonObject])
            else
                return (<- JR.new "GDObject" #[l_type, l_jsonObject])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDObjectFactory",
    javaName := "org.allbinary.gdevelop.json.GDObjectFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("SPRITE", JV.null), ("TILE_MAP", JV.null), ("PARTICLE_SYSTEM_PARTICLE_EMITTER", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("create_1", #["JSONObject"], false, m_create_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDObjectFactory


