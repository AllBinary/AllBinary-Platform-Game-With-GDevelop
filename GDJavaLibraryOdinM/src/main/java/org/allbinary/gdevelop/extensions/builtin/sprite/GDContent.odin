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
GDContent__sinit: i64 = 0;
GDContent__clinit :: proc() -> i64 {
    if GDContent__sinit != 0 { return 0; }
    GDContent__sinit = 1;
    Object__clinit();
    return 0;
}
GDContent__initFields :: proc(this: i64) -> i64 {
    GDContent__uset_directionList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDContent__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDContent__initFields(this);
        l_projectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDContent__uset_tilemapJsonFile(this, jm_getString_1(l_jsonObject, jgetf_TILEMAP_JSON_FILE(l_projectStrings)));
        if jexc != 0 { return 0; }
        GDContent__uset_tilesetJsonFile(this, jm_getString_1(l_jsonObject, jgetf_TILESET_JSON_FILE(l_projectStrings)));
        if jexc != 0 { return 0; }
        GDContent__uset_tilemapAtlasImage(this, jm_getString_1(l_jsonObject, jgetf_TILEMAP_ATLAS_IMAGE(l_projectStrings)));
        if jexc != 0 { return 0; }
        GDContent__uset_displayMode(this, jm_getString_1(l_jsonObject, jgetf_DISPLAY_MODE(l_projectStrings)));
        if jexc != 0 { return 0; }
        GDContent__uset_layerIndex(this, jm_getInt_1(l_jsonObject, jgetf_LAYER_INDEX(l_projectStrings)));
        if jexc != 0 { return 0; }
        l_levelIndex: i64 = 0;
        if jt(jm_has_1(l_jsonObject, jgetf_LEVEL_INDEX(l_projectStrings))) {
            jm_getInt_1(l_jsonObject, jgetf_LEVEL_INDEX(l_projectStrings));
            if jexc != 0 { return 0; }
        }
        GDContent__uset_levelIndex(this, l_levelIndex);
        GDContent__uset_animationSpeedScale(this, jm_getNumber_1(l_jsonObject, jgetf_ANIMATION_SPEED_SCALE(l_projectStrings)));
        if jexc != 0 { return 0; }
        GDContent__uset_animationFps(this, jm_getNumber_1(l_jsonObject, jgetf_ANIMATION_FPS(l_projectStrings)));
        if jexc != 0 { return 0; }
    return 0;
}
GDContent__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDContent__clinit();
    this := jnew(jcid_GDContent, jsize_GDContent);
    GDContent__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

