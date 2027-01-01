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
// jref GDObjectFactory SPRITE TILE_MAP PARTICLE_SYSTEM_PARTICLE_EMITTER
GDObjectFactory__sinit: i64 = 0;
GDObjectFactory__sv_instance: i64 = 0;
GDObjectFactory__sget_instance :: proc() -> i64 { if GDObjectFactory__sinit != 1 { GDObjectFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDObjectFactory__sv_instance); }
GDObjectFactory__sset_instance :: proc(v: i64) -> i64 { if GDObjectFactory__sinit != 1 { GDObjectFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDObjectFactory__sv_instance, v); return v; }
GDObjectFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDObjectFactory__sv_instance, GDObjectFactory__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDObjectFactory__clinit :: proc() -> i64 {
    if GDObjectFactory__sinit != 0 { return jr_classInitAgain(GDObjectFactory__sinit, "org.allbinary.gdevelop.json.GDObjectFactory"); }
    GDObjectFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDObjectFactory__sinit = 2; return 0; }
    GDObjectFactory__sbody();
    if jexc != 0 { GDObjectFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDObjectFactory__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDObjectFactory__uset_SPRITE(this, jr_str("Sprite"));
    jr_tpop(jfm);
    GDObjectFactory__uset_TILE_MAP(this, jr_str("TileMap::TileMap"));
    jr_tpop(jfm);
    GDObjectFactory__uset_PARTICLE_SYSTEM_PARTICLE_EMITTER(this, jr_str("ParticleSystem::ParticleEmitter"));
    jr_tpop(jfm);
    return 0;
}
GDObjectFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDObjectFactory__initFields(this);
}
GDObjectFactory__new_0 :: proc() -> i64 {
    if GDObjectFactory__sinit != 1 { GDObjectFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDObjectFactory, jsize_GDObjectFactory);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDObjectFactory__s_getInstance_0 :: proc() -> i64 {
    if GDObjectFactory__sinit != 1 { GDObjectFactory__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDObjectFactory__sget_instance(), jfm); }
    return 0;
}
GDObjectFactory__m_create_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    jfm := jr_enter();
    jbody: {
        l_gdProjectStrings: i64 = jr_own(GDProjectStrings__s_getInstance_0()); defer jr_ldrop(&l_gdProjectStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_type: i64 = jr_own(jm_getString_1(l_jsonObject, (jx(jgetf_TYPE(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_type);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jm_compareTo_1(l_type, GDObjectFactory__uget_SPRITE(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDSpriteObject__new_2(GDObjectFactory__uget_SPRITE(this), l_jsonObject), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_type, GDObjectFactory__uget_PARTICLE_SYSTEM_PARTICLE_EMITTER(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParticleSystemParticleEmitterObject__new_2(GDObjectFactory__uget_PARTICLE_SYSTEM_PARTICLE_EMITTER(this), l_jsonObject), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_type, GDObjectFactory__uget_TILE_MAP(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDTileMapObject__new_2(GDObjectFactory__uget_TILE_MAP(this), l_jsonObject), jfm); }
        } else {
            { return jr_ret(GDObject__new_2(l_type, l_jsonObject), jfm); }
        }
    }
    return 0;
}

