/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// jpackage org.allbinary.game.behavior.topview
// jimport org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior
// jimport org.allbinary.game.layer.AllBinaryTiledLayer
// jimport org.allbinary.game.layer.GDCustomGameLayer
// jimport org.allbinary.game.physics.acceleration.GravityUtil
// jimport org.allbinary.game.physics.velocity.VelocityProperties
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.layer.AllBinaryLayer
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.media.graphics.geography.map.BasicGeographicMap
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCellType
// jimport org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.view.ViewPositionBase

// jclass GeographicMapTopViewMaskGameLayerBehavior extends GeographicMapTopViewLayerBehavior
// jfield GeographicMapTopViewMaskGameLayerBehavior logUtil gravityUtil geographicMapBehavior unsafeGeographicMapCellPositionList unsafePossibleGeographicMapCellPositionList autoStepBlocks
// jref GeographicMapTopViewMaskGameLayerBehavior logUtil gravityUtil geographicMapBehavior unsafeGeographicMapCellPositionList unsafePossibleGeographicMapCellPositionList
// jprivate GeographicMapTopViewMaskGameLayerBehavior get_5
// jprivate GeographicMapTopViewMaskGameLayerBehavior getLeftPosition_2
// jprivate GeographicMapTopViewMaskGameLayerBehavior getRightPosition_2
GeographicMapTopViewMaskGameLayerBehavior__sinit: i64 = 0;
GeographicMapTopViewMaskGameLayerBehavior__clinit :: proc() -> i64 {
    if GeographicMapTopViewMaskGameLayerBehavior__sinit != 0 { return jr_classInitAgain(GeographicMapTopViewMaskGameLayerBehavior__sinit, "org.allbinary.game.behavior.topview.GeographicMapTopViewMaskGameLayerBehavior"); }
    GeographicMapTopViewMaskGameLayerBehavior__sinit = 1;
    GeographicMapTopViewLayerBehavior__clinit();
    if jexc != 0 { GeographicMapTopViewMaskGameLayerBehavior__sinit = 2; }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GeographicMapTopViewMaskGameLayerBehavior__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GeographicMapTopViewMaskGameLayerBehavior__uset_gravityUtil(this, GravityUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GeographicMapTopViewMaskGameLayerBehavior__uset_geographicMapBehavior(this, MultiGeographicMapBehavior__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GeographicMapTopViewMaskGameLayerBehavior__uset_unsafeGeographicMapCellPositionList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GeographicMapTopViewMaskGameLayerBehavior__uset_unsafePossibleGeographicMapCellPositionList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__init_3 :: proc(this: i64, p_maxGravityActionIndex: i64, p_autoStepBlocks: i64, p_offsetY: i64) -> i64 {
    l_maxGravityActionIndex: i64 = p_maxGravityActionIndex;
    l_autoStepBlocks: i64 = p_autoStepBlocks;
    l_offsetY: i64 = p_offsetY;
    jfm := jr_enter();
        GeographicMapTopViewLayerBehavior__init_1(this, l_maxGravityActionIndex);
        if jexc != 0 { return 0; }
        GeographicMapTopViewMaskGameLayerBehavior__initFields(this);
        if jexc != 0 { return 0; }
        jr_tpop(jfm);
        GeographicMapTopViewMaskGameLayerBehavior__uset_autoStepBlocks(this, l_autoStepBlocks);
        jr_tpop(jfm);
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__new_3 :: proc(p_maxGravityActionIndex: i64, p_autoStepBlocks: i64, p_offsetY: i64) -> i64 {
    if GeographicMapTopViewMaskGameLayerBehavior__sinit != 1 { GeographicMapTopViewMaskGameLayerBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GeographicMapTopViewMaskGameLayerBehavior, jsize_GeographicMapTopViewMaskGameLayerBehavior);
    GeographicMapTopViewMaskGameLayerBehavior__init_3(this, p_maxGravityActionIndex, p_autoStepBlocks, p_offsetY);
    if jexc != 0 { return 0; }
    return this;
}
GeographicMapTopViewMaskGameLayerBehavior__m_gravity_4 :: proc(this: i64, p_velocityProperties: i64, p_geographicMapInterfaceArray: i64, p_geographicMapCellTypeArray: i64, p_geographicMapCellPosition: i64) -> i64 {
    l_velocityProperties: i64 = p_velocityProperties;
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_geographicMapCellTypeArray: i64 = p_geographicMapCellTypeArray;
    l_geographicMapCellPosition: i64 = p_geographicMapCellPosition;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_geographicMapCellPosition != (jx(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) or_break jbody))), jfm) {
            jm_getCellTypeAt_3(GeographicMapTopViewMaskGameLayerBehavior__uget_geographicMapBehavior(this), l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_hasSolidBlock: i64 = jm_hasSolidBlock_2(this, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot(l_hasSolidBlock)), jfm) {
                jm_process_2(GeographicMapTopViewMaskGameLayerBehavior__uget_gravityUtil(this), l_velocityProperties, (jx(jgetf_GAME_GRAVITY_VELOCITY(GeographicMapTopViewMaskGameLayerBehavior__uget_gravityUtil(this))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_limitXYToForwardAndReverseMaxVelocity_0(l_velocityProperties);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_gravity_0(this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
            }
        }
    }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__m_get_5 :: proc(this: i64, p_geographicMapInterfaceArray: i64, p_geographicMapCellPositionList: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_geographicMapCellPositionList: i64 = p_geographicMapCellPositionList;
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_customGameLayer: i64 = jr_own(l_layer); defer jr_ldrop(&l_customGameLayer);
        jr_tpop(jfm);
        l_frame: i64 = jm_getFrame_0((jx(jm_getIndexedAnimationInterface_0(l_customGameLayer)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_maskRectangle: i64 = jr_own(jr_aget(jr_aget(jgetf_rectangleArrayOfArrays(l_customGameLayer), jgetf_animation(jgetf_gdObject(l_customGameLayer))), l_frame)); defer jr_ldrop(&l_maskRectangle);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_maskPoint: i64 = jr_own(jm_getPoint_0(l_maskRectangle)); defer jr_ldrop(&l_maskPoint);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_viewPosition: i64 = jr_own(jm_getViewPosition_0(l_customGameLayer)); defer jr_ldrop(&l_viewPosition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_viewX: i64 = jm_getX_0(l_viewPosition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_viewY: i64 = jm_getY_0(l_viewPosition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_xCellPosition: i64 = ji(ji(l_viewX + jm_getX_0(l_maskPoint)) + ji(0 - l_x));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_yCellPosition: i64 = ji(ji(l_viewY + jm_getY_0(l_maskPoint)) + ji(0 - l_y));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_x2CellPosition: i64 = ji(ji(ji(l_viewX + (jx(jm_getX_0(l_maskPoint)) or_break jbody)) + ji(0 - l_x)) + jm_getWidth_0(l_maskRectangle));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y2CellPosition: i64 = ji(ji(ji(l_viewY + (jx(jm_getY_0(l_maskPoint)) or_break jbody)) + ji(0 - l_y)) + jm_getHeight_0(l_maskRectangle));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(jm_getCellPositionAtNoThrow_5((jx(jr_aget(l_geographicMapInterfaceArray, 0)) or_break jbody), l_xCellPosition, l_yCellPosition, l_x2CellPosition, l_y2CellPosition, l_geographicMapCellPositionList), jfm); }
    }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__m_getLeftPosition_2 :: proc(this: i64, p_geographicMapInterfaceArray: i64, p_layer: i64) -> i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        l_customGameLayer: i64 = jr_own(l_layer); defer jr_ldrop(&l_customGameLayer);
        jr_tpop(jfm);
        l_frame: i64 = jm_getFrame_0((jx(jm_getIndexedAnimationInterface_0(l_customGameLayer)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_maskRectangle: i64 = jr_own(jr_aget(jr_aget(jgetf_rectangleArrayOfArrays(l_customGameLayer), jgetf_animation(jgetf_gdObject(l_customGameLayer))), l_frame)); defer jr_ldrop(&l_maskRectangle);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_maskPoint: i64 = jr_own(jm_getPoint_0(l_maskRectangle)); defer jr_ldrop(&l_maskPoint);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_viewPosition: i64 = jr_own(jm_getViewPosition_0(l_customGameLayer)); defer jr_ldrop(&l_viewPosition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_viewX: i64 = jm_getX_0(l_viewPosition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_viewY: i64 = jm_getY_0(l_viewPosition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_xCellPosition: i64 = ji(l_viewX + jm_getX_0(l_maskPoint));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_yCellPosition: i64 = ji(ji(l_viewY + (jx(jm_getY_0(l_maskPoint)) or_break jbody)) + jm_getHeight_0(l_maskRectangle));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(jm_getCellPositionAtXYNoThrow_2((jx(jr_aget(l_geographicMapInterfaceArray, 0)) or_break jbody), l_xCellPosition, l_yCellPosition), jfm); }
    }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__m_getRightPosition_2 :: proc(this: i64, p_geographicMapInterfaceArray: i64, p_layer: i64) -> i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        l_customGameLayer: i64 = jr_own(l_layer); defer jr_ldrop(&l_customGameLayer);
        jr_tpop(jfm);
        l_frame: i64 = jm_getFrame_0((jx(jm_getIndexedAnimationInterface_0(l_customGameLayer)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_maskRectangle: i64 = jr_own(jr_aget(jr_aget(jgetf_rectangleArrayOfArrays(l_customGameLayer), jgetf_animation(jgetf_gdObject(l_customGameLayer))), l_frame)); defer jr_ldrop(&l_maskRectangle);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_maskPoint: i64 = jr_own(jm_getPoint_0(l_maskRectangle)); defer jr_ldrop(&l_maskPoint);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_viewPosition: i64 = jr_own(jm_getViewPosition_0(l_customGameLayer)); defer jr_ldrop(&l_viewPosition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_viewX: i64 = jm_getX_0(l_viewPosition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_viewY: i64 = jm_getY_0(l_viewPosition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_xCellPosition: i64 = ji(ji(l_viewX + (jx(jm_getX_0(l_maskPoint)) or_break jbody)) + jm_getWidth_0(l_maskRectangle));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_yCellPosition: i64 = ji(ji(l_viewY + (jx(jm_getY_0(l_maskPoint)) or_break jbody)) + jm_getHeight_0(l_maskRectangle));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(jm_getCellPositionAtXYNoThrow_2((jx(jr_aget(l_geographicMapInterfaceArray, 0)) or_break jbody), l_xCellPosition, l_yCellPosition), jfm); }
    }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__m_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 :: proc(this: i64, p_geographicMapInterfaceArray: i64, p_geographicMapCellTypeArray: i64, p_velocityProperties: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_geographicMapCellTypeArray: i64 = p_geographicMapCellTypeArray;
    l_velocityProperties: i64 = p_velocityProperties;
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_geographicMapCellPositionList: i64 = jr_own(GeographicMapTopViewMaskGameLayerBehavior__uget_unsafeGeographicMapCellPositionList(this)); defer jr_ldrop(&l_geographicMapCellPositionList);
        jr_tpop(jfm);
        jm_get_5(this, l_geographicMapInterfaceArray, l_geographicMapCellPositionList, l_layer, l_x, l_y);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_geographicMapCellPosition: i64 = jr_own(jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5(this, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPositionList, l_velocityProperties, l_layer)); defer jr_ldrop(&l_geographicMapCellPosition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_geographicMapCellPosition == (jx(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) or_break jbody))), jfm) {
            { return jr_ret(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION(), jfm); }
        } else {
        }
        { return jr_ret(l_geographicMapCellPosition, jfm); }
    }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__m_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 :: proc(this: i64, p_geographicMapInterfaceArray: i64, p_geographicMapCellTypeArray: i64, p_geographicMapCellPositionList: i64, p_velocityProperties: i64, p_layer: i64) -> i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_geographicMapCellTypeArray: i64 = p_geographicMapCellTypeArray;
    l_geographicMapCellPositionList: i64 = p_geographicMapCellPositionList;
    l_velocityProperties: i64 = p_velocityProperties;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        jm_clear_0(GeographicMapTopViewMaskGameLayerBehavior__uget_unsafePossibleGeographicMapCellPositionList(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jm_size_0(l_geographicMapCellPositionList)) or_break jbody) > 0)), jfm) {
            l_size: i64 = jm_size_0(l_geographicMapCellPositionList);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_1 := true;
                for {
                    if !jfirst_1 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_1 = false;
                    if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
                l_possibleStepGeographicMapCellPosition: i64 = jr_own(jm_get_1(l_geographicMapCellPositionList, l_index)); defer jr_ldrop(&l_possibleStepGeographicMapCellPosition);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_tiledLayer: i64 = jr_own(jm_getAllBinaryTiledLayer_0((jx(jr_aget(l_geographicMapInterfaceArray, 0)) or_break jbody))); defer jr_ldrop(&l_tiledLayer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb((jx(jm_getColumn_0(l_possibleStepGeographicMapCellPosition)) or_break jbody) > 0)) && jt(jb((jx(jm_getRow_0(l_possibleStepGeographicMapCellPosition)) or_break jbody) > 0)))) && jt(jb((jx(jm_getColumn_0(l_possibleStepGeographicMapCellPosition)) or_break jbody) < (jx(jm_getColumns_0(l_tiledLayer)) or_break jbody))))) && jt(jb((jx(jm_getRow_0(l_possibleStepGeographicMapCellPosition)) or_break jbody) < (jx(jm_getRows_0(l_tiledLayer)) or_break jbody))))), jfm) {
                    jm_getCellTypeAt_3(GeographicMapTopViewMaskGameLayerBehavior__uget_geographicMapBehavior(this), l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_hasSolidBlock: i64 = jm_hasSolidBlock_2(this, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_hasOffMap: i64 = jm_isOffMap_2(this, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(l_hasSolidBlock) || jt(l_hasOffMap))), jfm) {
                        { return jr_ret(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION(), jfm); }
                    } else {
                        jm_add_1(GeographicMapTopViewMaskGameLayerBehavior__uget_unsafePossibleGeographicMapCellPositionList(this), l_possibleStepGeographicMapCellPosition);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                }
            }
            if jr_tv(jt(jb((jx(jm_size_0(GeographicMapTopViewMaskGameLayerBehavior__uget_unsafePossibleGeographicMapCellPositionList(this))) or_break jbody) > 0)), jfm) {
                { return jr_ret(jm_get_1(GeographicMapTopViewMaskGameLayerBehavior__uget_unsafePossibleGeographicMapCellPositionList(this), 0), jfm); }
            }
        } else {
        }
        { return jr_ret(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION(), jfm); }
    }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__m_moveAndLand_7 :: proc(this: i64, p_geographicMapInterfaceArray: i64, p_geographicMapCellTypeArray: i64, p_geographicMapCellPosition: i64, p_velocityProperties: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_geographicMapCellTypeArray: i64 = p_geographicMapCellTypeArray;
    l_geographicMapCellPosition: i64 = p_geographicMapCellPosition;
    l_velocityProperties: i64 = p_velocityProperties;
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_geographicMapCellPosition != (jx(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) or_break jbody))), jfm) {
            l_topViewCharacterInterface: i64 = jr_own((l_layer)); defer jr_ldrop(&l_topViewCharacterInterface);
            jr_tpop(jfm);
            jm_terrainMove_4(l_topViewCharacterInterface, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_x, l_y);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
        }
    }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__m_move_6 :: proc(this: i64, p_geographicMapInterfaceArray: i64, p_geographicMapCellTypeArray: i64, p_velocityProperties: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_geographicMapCellTypeArray: i64 = p_geographicMapCellTypeArray;
    l_velocityProperties: i64 = p_velocityProperties;
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_geographicMapCellPosition: i64 = jr_own(jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(this, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y)); defer jr_ldrop(&l_geographicMapCellPosition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_moveAndLand_7(this, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer, l_x, l_y);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_geographicMapCellPosition == (jx(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) or_break jbody))), jfm) {
            { return 0; }
        } else {
            { return 1; }
        }
    }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__m_left_4 :: proc(this: i64, p_geographicMapInterfaceArray: i64, p_geographicMapCellTypeArray: i64, p_velocityProperties: i64, p_layer: i64) -> i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_geographicMapCellTypeArray: i64 = p_geographicMapCellTypeArray;
    l_velocityProperties: i64 = p_velocityProperties;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        l_geographicMapCellPosition: i64 = jr_own(jm_getLeftPosition_2(this, l_geographicMapInterfaceArray, l_layer)); defer jr_ldrop(&l_geographicMapCellPosition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_geographicMapCellPosition != (jx(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) or_break jbody))), jfm) {
            l_possibleStepGeographicMapCellPosition: i64 = jr_own(jm_getAt_2((jx(jm_getGeographicMapCellPositionFactory_0((jx(jr_aget(l_geographicMapInterfaceArray, 0)) or_break jbody))) or_break jbody), (jx(jm_getColumn_0(l_geographicMapCellPosition)) or_break jbody), ji((jx(jm_getRow_0(l_geographicMapCellPosition)) or_break jbody) - 1))); defer jr_ldrop(&l_possibleStepGeographicMapCellPosition);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_getCellTypeAt_3(GeographicMapTopViewMaskGameLayerBehavior__uget_geographicMapBehavior(this), l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_hasSolidBlock: i64 = jm_hasSolidBlock_2(this, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_topViewCharacterInterface: i64 = jr_own((l_layer)); defer jr_ldrop(&l_topViewCharacterInterface);
            jr_tpop(jfm);
            if jr_tv(jt(l_hasSolidBlock), jfm) {
                if jr_tv(jt(GeographicMapTopViewMaskGameLayerBehavior__uget_autoStepBlocks(this)), jfm) {
                    jm_leftp_0(l_topViewCharacterInterface);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_setint_1((jx(jm_getVelocityXBasicDecimalP_0(l_velocityProperties)) or_break jbody), 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            } else {
                jm_leftp_0(l_topViewCharacterInterface);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__m_right_4 :: proc(this: i64, p_geographicMapInterfaceArray: i64, p_geographicMapCellTypeArray: i64, p_velocityProperties: i64, p_layer: i64) -> i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_geographicMapCellTypeArray: i64 = p_geographicMapCellTypeArray;
    l_velocityProperties: i64 = p_velocityProperties;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        l_geographicMapCellPosition: i64 = jr_own(jm_getRightPosition_2(this, l_geographicMapInterfaceArray, l_layer)); defer jr_ldrop(&l_geographicMapCellPosition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_geographicMapCellPosition != (jx(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) or_break jbody))), jfm) {
            l_possibleStepGeographicMapCellPosition: i64 = jr_own(jm_getAt_2((jx(jm_getGeographicMapCellPositionFactory_0((jx(jr_aget(l_geographicMapInterfaceArray, 0)) or_break jbody))) or_break jbody), (jx(jm_getColumn_0(l_geographicMapCellPosition)) or_break jbody), ji((jx(jm_getRow_0(l_geographicMapCellPosition)) or_break jbody) - 1))); defer jr_ldrop(&l_possibleStepGeographicMapCellPosition);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_getCellTypeAt_3(GeographicMapTopViewMaskGameLayerBehavior__uget_geographicMapBehavior(this), l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_hasSolidBlock: i64 = jm_hasSolidBlock_2(this, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_topViewCharacterInterface: i64 = jr_own((l_layer)); defer jr_ldrop(&l_topViewCharacterInterface);
            jr_tpop(jfm);
            if jr_tv(jt(l_hasSolidBlock), jfm) {
                if jr_tv(jt(GeographicMapTopViewMaskGameLayerBehavior__uget_autoStepBlocks(this)), jfm) {
                    jm_rightp_0(l_topViewCharacterInterface);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_setint_1((jx(jm_getVelocityXBasicDecimalP_0(l_velocityProperties)) or_break jbody), 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            } else {
                jm_rightp_0(l_topViewCharacterInterface);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}

