/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *   
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport org.allbinary.game.GameInfo
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.layer.AllBinaryLayer
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.media.graphics.geography.map.BasicGeographicMap
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCellType
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
// jimport org.allbinary.media.graphics.geography.map.GeographicMapEventHandler

// jclass GDGameLayerManager extends AllBinaryGameLayerManager implements GeographicMapCompositeInterface
// jfield GDGameLayerManager geographicMapInterfaceArray geographicMapCellTypeArray layout
GDGameLayerManager__sinit: i64 = 0;
GDGameLayerManager__sv_MAX_LEVEL: i64 = 0;
GDGameLayerManager__sget_MAX_LEVEL :: proc() -> i64 { GDGameLayerManager__clinit(); return GDGameLayerManager__sv_MAX_LEVEL; }
GDGameLayerManager__sset_MAX_LEVEL :: proc(v: i64) -> i64 { GDGameLayerManager__clinit(); GDGameLayerManager__sv_MAX_LEVEL = v; return v; }
GDGameLayerManager__clinit :: proc() -> i64 {
    if GDGameLayerManager__sinit != 0 { return 0; }
    GDGameLayerManager__sinit = 1;
    AllBinaryGameLayerManager__clinit();
    GDGameLayerManager__sv_MAX_LEVEL = 7;
    return 0;
}
GDGameLayerManager__initFields :: proc(this: i64) -> i64 {
    GDGameLayerManager__uset_geographicMapInterfaceArray(this, BasicGeographicMap__sget_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY());
    if jexc != 0 { return 0; }
    GDGameLayerManager__uset_geographicMapCellTypeArray(this, GeographicMapCellType__sget_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY());
    if jexc != 0 { return 0; }
    GDGameLayerManager__uset_layout(this, 0);
    if jexc != 0 { return 0; }
    return 0;
}
GDGameLayerManager__init_3 :: proc(this: i64, p_backgroundBasicColor: i64, p_foregroundBasicColor: i64, p_gameInfo: i64) -> i64 {
    l_backgroundBasicColor: i64 = p_backgroundBasicColor;
    l_foregroundBasicColor: i64 = p_foregroundBasicColor;
    l_gameInfo: i64 = p_gameInfo;
        AllBinaryGameLayerManager__init_3(this, l_backgroundBasicColor, l_foregroundBasicColor, l_gameInfo);
        if jexc != 0 { return 0; }
        GDGameLayerManager__initFields(this);
    return 0;
}
GDGameLayerManager__new_3 :: proc(p_backgroundBasicColor: i64, p_foregroundBasicColor: i64, p_gameInfo: i64) -> i64 {
    GDGameLayerManager__clinit();
    this := jnew(jcid_GDGameLayerManager, jsize_GDGameLayerManager);
    GDGameLayerManager__init_3(this, p_backgroundBasicColor, p_foregroundBasicColor, p_gameInfo);
    if jexc != 0 { return 0; }
    return this;
}
GDGameLayerManager__m_remove_1 :: proc(this: i64, p_layerInterface: i64) -> i64 {
    l_layerInterface: i64 = p_layerInterface;
        if jt(jb(l_layerInterface == 0)) {
            jm_putF_3(GDGameLayerManager__uget_logUtil(this), jr_str("Remove: null"), this, jr_str("remove"));
            if jexc != 0 { return 0; }
            { return 0; }
        }
        AllBinaryGameLayerManager__m_remove_1(this, l_layerInterface);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayerManager__m_getGeographicMapInterface_0 :: proc(this: i64) -> i64 {
        { return GDGameLayerManager__uget_geographicMapInterfaceArray(this); }
    return 0;
}
GDGameLayerManager__m_setGeographicMapInterface_1 :: proc(this: i64, p_geographicMapInterfaceArray: i64) -> i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
        l_commonStrings: i64 = CommonStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_putF_3(GDGameLayerManager__uget_logUtil(this), jladd(jgetf_START(l_commonStrings), this), this, jgetf_PROCESS(l_commonStrings));
        if jexc != 0 { return 0; }
        GDGameLayerManager__uset_geographicMapInterfaceArray(this, l_geographicMapInterfaceArray);
        GDGameLayerManager__uset_geographicMapCellTypeArray(this, jr_newArray(jr_alen(GDGameLayerManager__uget_geographicMapInterfaceArray(this))));
        if jexc != 0 { return 0; }
        l_geographicMapEventHandler: i64 = GeographicMapEventHandler__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_fireEvent_0(l_geographicMapEventHandler);
        if jexc != 0 { return 0; }
        jm_removeAllListeners_0(l_geographicMapEventHandler);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayerManager__m_geographicMapCellTypeArray_0 :: proc(this: i64) -> i64 {
        { return GDGameLayerManager__uget_geographicMapCellTypeArray(this); }
    return 0;
}

