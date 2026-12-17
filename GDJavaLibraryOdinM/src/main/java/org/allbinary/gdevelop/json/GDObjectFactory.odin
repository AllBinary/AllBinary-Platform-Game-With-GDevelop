/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json
// jimport org.allbinary.gdevelop.extensions.builtin.sprite.GDParticleSystemParticleEmitterObject
// jimport org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject
// jimport org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject
// jimport org.json.JSONObject

// jclass GDObjectFactory extends Object
// jfield GDObjectFactory SPRITE TILE_MAP PARTICLE_SYSTEM_PARTICLE_EMITTER
GDObjectFactory__sinit: i64 = 0;
GDObjectFactory__sv_instance: i64 = 0;
GDObjectFactory__sget_instance :: proc() -> i64 { GDObjectFactory__clinit(); return GDObjectFactory__sv_instance; }
GDObjectFactory__sset_instance :: proc(v: i64) -> i64 { GDObjectFactory__clinit(); GDObjectFactory__sv_instance = v; return v; }
GDObjectFactory__clinit :: proc() -> i64 {
    if GDObjectFactory__sinit != 0 { return 0; }
    GDObjectFactory__sinit = 1;
    Object__clinit();
    GDObjectFactory__sv_instance = GDObjectFactory__new_0();
    return 0;
}
GDObjectFactory__initFields :: proc(this: i64) -> i64 {
    GDObjectFactory__uset_SPRITE(this, jr_str("Sprite"));
    if jexc != 0 { return 0; }
    GDObjectFactory__uset_TILE_MAP(this, jr_str("TileMap::TileMap"));
    if jexc != 0 { return 0; }
    GDObjectFactory__uset_PARTICLE_SYSTEM_PARTICLE_EMITTER(this, jr_str("ParticleSystem::ParticleEmitter"));
    if jexc != 0 { return 0; }
    return 0;
}
GDObjectFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDObjectFactory__initFields(this);
}
GDObjectFactory__new_0 :: proc() -> i64 {
    GDObjectFactory__clinit();
    this := jnew(jcid_GDObjectFactory, jsize_GDObjectFactory);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDObjectFactory__s_getInstance_0 :: proc() -> i64 {
    GDObjectFactory__clinit();
        { return GDObjectFactory__sget_instance(); }
    return 0;
}
GDObjectFactory__m_create_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_type: i64 = jm_getString_1(l_jsonObject, jgetf_TYPE(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        if jt(jb(jm_compareTo_1(l_type, GDObjectFactory__uget_SPRITE(this)) == 0)) {
            { return GDSpriteObject__new_2(GDObjectFactory__uget_SPRITE(this), l_jsonObject); }
        } else if jt(jb(jm_compareTo_1(l_type, GDObjectFactory__uget_PARTICLE_SYSTEM_PARTICLE_EMITTER(this)) == 0)) {
            { return GDParticleSystemParticleEmitterObject__new_2(GDObjectFactory__uget_PARTICLE_SYSTEM_PARTICLE_EMITTER(this), l_jsonObject); }
        } else if jt(jb(jm_compareTo_1(l_type, GDObjectFactory__uget_TILE_MAP(this)) == 0)) {
            { return GDTileMapObject__new_2(GDObjectFactory__uget_TILE_MAP(this), l_jsonObject); }
        } else {
            { return GDObject__new_2(l_type, l_jsonObject); }
        }
    return 0;
}

