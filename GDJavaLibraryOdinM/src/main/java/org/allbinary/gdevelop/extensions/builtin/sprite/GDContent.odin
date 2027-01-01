/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.extensions.builtin.sprite
// jimport org.allbinary.gdevelop.json.GDProjectStrings
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONObject

// jclass GDContent extends Object
// jfield GDContent tilemapJsonFile tilesetJsonFile tilemapAtlasImage displayMode layerIndex levelIndex animationSpeedScale animationFps directionList
// jref GDContent tilemapJsonFile tilesetJsonFile tilemapAtlasImage displayMode animationSpeedScale animationFps directionList
GDContent__sinit: i64 = 0;
GDContent__clinit :: proc() -> i64 {
    if GDContent__sinit != 0 { return jr_classInitAgain(GDContent__sinit, "org.allbinary.gdevelop.extensions.builtin.sprite.GDContent"); }
    GDContent__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDContent__sinit = 2; }
    return 0;
}
GDContent__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDContent__uset_directionList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDContent__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDContent__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        l_projectStrings: i64 = jr_own(GDProjectStrings__s_getInstance_0()); defer jr_ldrop(&l_projectStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDContent__uset_tilemapJsonFile(this, (jx(jm_getString_1(l_jsonObject, (jx(jgetf_TILEMAP_JSON_FILE(l_projectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDContent__uset_tilesetJsonFile(this, (jx(jm_getString_1(l_jsonObject, (jx(jgetf_TILESET_JSON_FILE(l_projectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDContent__uset_tilemapAtlasImage(this, (jx(jm_getString_1(l_jsonObject, (jx(jgetf_TILEMAP_ATLAS_IMAGE(l_projectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDContent__uset_displayMode(this, (jx(jm_getString_1(l_jsonObject, (jx(jgetf_DISPLAY_MODE(l_projectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDContent__uset_layerIndex(this, (jx(jm_getInt_1(l_jsonObject, (jx(jgetf_LAYER_INDEX(l_projectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        l_levelIndex: i64 = 0;
        if jr_tv(jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_LEVEL_INDEX(l_projectStrings)) or_break jbody))) or_break jbody)), jfm) {
            l_levelIndex = jm_getInt_1(l_jsonObject, (jx(jgetf_LEVEL_INDEX(l_projectStrings)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDContent__uset_levelIndex(this, l_levelIndex);
        jr_tpop(jfm);
        GDContent__uset_animationSpeedScale(this, (jx(Double__s_valueOf_1((jx(jm_getDouble_1(l_jsonObject, (jx(jgetf_ANIMATION_SPEED_SCALE(l_projectStrings)) or_break jbody))) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDContent__uset_animationFps(this, (jx(Double__s_valueOf_1((jx(jm_getDouble_1(l_jsonObject, (jx(jgetf_ANIMATION_FPS(l_projectStrings)) or_break jbody))) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDContent__new_1 :: proc(p_jsonObject: i64) -> i64 {
    if GDContent__sinit != 1 { GDContent__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDContent, jsize_GDContent);
    GDContent__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

