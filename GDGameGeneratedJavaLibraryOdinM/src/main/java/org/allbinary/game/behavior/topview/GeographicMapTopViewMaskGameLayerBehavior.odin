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
GeographicMapTopViewMaskGameLayerBehavior__sinit: i64 = 0;
GeographicMapTopViewMaskGameLayerBehavior__clinit :: proc() -> i64 {
    if GeographicMapTopViewMaskGameLayerBehavior__sinit != 0 { return 0; }
    GeographicMapTopViewMaskGameLayerBehavior__sinit = 1;
    GeographicMapTopViewLayerBehavior__clinit();
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__initFields :: proc(this: i64) -> i64 {
    GeographicMapTopViewMaskGameLayerBehavior__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GeographicMapTopViewMaskGameLayerBehavior__uset_gravityUtil(this, GravityUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GeographicMapTopViewMaskGameLayerBehavior__uset_geographicMapBehavior(this, MultiGeographicMapBehavior__new_0());
    if jexc != 0 { return 0; }
    GeographicMapTopViewMaskGameLayerBehavior__uset_unsafeGeographicMapCellPositionList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GeographicMapTopViewMaskGameLayerBehavior__uset_unsafePossibleGeographicMapCellPositionList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__init_3 :: proc(this: i64, p_maxGravityActionIndex: i64, p_autoStepBlocks: i64, p_offsetY: i64) -> i64 {
    l_maxGravityActionIndex: i64 = p_maxGravityActionIndex;
    l_autoStepBlocks: i64 = p_autoStepBlocks;
    l_offsetY: i64 = p_offsetY;
        GeographicMapTopViewLayerBehavior__init_1(this, l_maxGravityActionIndex);
        if jexc != 0 { return 0; }
        GeographicMapTopViewMaskGameLayerBehavior__initFields(this);
        GeographicMapTopViewMaskGameLayerBehavior__uset_autoStepBlocks(this, l_autoStepBlocks);
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__new_3 :: proc(p_maxGravityActionIndex: i64, p_autoStepBlocks: i64, p_offsetY: i64) -> i64 {
    GeographicMapTopViewMaskGameLayerBehavior__clinit();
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
        if jt(jb(l_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            jm_getCellTypeAt_3(GeographicMapTopViewMaskGameLayerBehavior__uget_geographicMapBehavior(this), l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition);
            if jexc != 0 { return 0; }
            l_hasSolidBlock: i64 = jm_hasSolidBlock_2(this, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray);
            if jexc != 0 { return 0; }
            if jt(jnot(l_hasSolidBlock)) {
                jm_process_2(GeographicMapTopViewMaskGameLayerBehavior__uget_gravityUtil(this), l_velocityProperties, jgetf_GAME_GRAVITY_VELOCITY(GeographicMapTopViewMaskGameLayerBehavior__uget_gravityUtil(this)));
                if jexc != 0 { return 0; }
                jm_limitXYToForwardAndReverseMaxVelocity_0(l_velocityProperties);
                if jexc != 0 { return 0; }
                jm_gravity_0(this);
                if jexc != 0 { return 0; }
            } else {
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
        l_customGameLayer: i64 = l_layer;
        l_frame: i64 = jm_getFrame_0(jm_getIndexedAnimationInterface_0(l_customGameLayer));
        if jexc != 0 { return 0; }
        l_maskRectangle: i64 = jr_aget(jr_aget(jgetf_rectangleArrayOfArrays(l_customGameLayer), jgetf_animation(jgetf_gdObject(l_customGameLayer))), l_frame);
        if jexc != 0 { return 0; }
        l_maskPoint: i64 = jm_getPoint_0(l_maskRectangle);
        if jexc != 0 { return 0; }
        l_viewPosition: i64 = jm_getViewPosition_0(l_customGameLayer);
        if jexc != 0 { return 0; }
        l_viewX: i64 = jm_getX_0(l_viewPosition);
        if jexc != 0 { return 0; }
        l_viewY: i64 = jm_getY_0(l_viewPosition);
        if jexc != 0 { return 0; }
        l_xCellPosition: i64 = ji(ji(l_viewX + jm_getX_0(l_maskPoint)) + ji(0 - l_x));
        if jexc != 0 { return 0; }
        l_yCellPosition: i64 = ji(ji(l_viewY + jm_getY_0(l_maskPoint)) + ji(0 - l_y));
        if jexc != 0 { return 0; }
        l_x2CellPosition: i64 = jladd(ji(ji(l_viewX + jm_getX_0(l_maskPoint)) + ji(0 - l_x)), jm_getWidth_0(l_maskRectangle));
        if jexc != 0 { return 0; }
        l_y2CellPosition: i64 = jladd(ji(ji(l_viewY + jm_getY_0(l_maskPoint)) + ji(0 - l_y)), jm_getHeight_0(l_maskRectangle));
        if jexc != 0 { return 0; }
        { return jm_getCellPositionAtNoThrow_5(jr_aget(l_geographicMapInterfaceArray, 0), l_xCellPosition, l_yCellPosition, l_x2CellPosition, l_y2CellPosition, l_geographicMapCellPositionList); }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__m_getLeftPosition_2 :: proc(this: i64, p_geographicMapInterfaceArray: i64, p_layer: i64) -> i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_layer: i64 = p_layer;
        l_customGameLayer: i64 = l_layer;
        l_frame: i64 = jm_getFrame_0(jm_getIndexedAnimationInterface_0(l_customGameLayer));
        if jexc != 0 { return 0; }
        l_maskRectangle: i64 = jr_aget(jr_aget(jgetf_rectangleArrayOfArrays(l_customGameLayer), jgetf_animation(jgetf_gdObject(l_customGameLayer))), l_frame);
        if jexc != 0 { return 0; }
        l_maskPoint: i64 = jm_getPoint_0(l_maskRectangle);
        if jexc != 0 { return 0; }
        l_viewPosition: i64 = jm_getViewPosition_0(l_customGameLayer);
        if jexc != 0 { return 0; }
        l_viewX: i64 = jm_getX_0(l_viewPosition);
        if jexc != 0 { return 0; }
        l_viewY: i64 = jm_getY_0(l_viewPosition);
        if jexc != 0 { return 0; }
        l_xCellPosition: i64 = ji(l_viewX + jm_getX_0(l_maskPoint));
        if jexc != 0 { return 0; }
        l_yCellPosition: i64 = jladd(ji(l_viewY + jm_getY_0(l_maskPoint)), jm_getHeight_0(l_maskRectangle));
        if jexc != 0 { return 0; }
        { return jm_getCellPositionAtXYNoThrow_2(jr_aget(l_geographicMapInterfaceArray, 0), l_xCellPosition, l_yCellPosition); }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__m_getRightPosition_2 :: proc(this: i64, p_geographicMapInterfaceArray: i64, p_layer: i64) -> i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_layer: i64 = p_layer;
        l_customGameLayer: i64 = l_layer;
        l_frame: i64 = jm_getFrame_0(jm_getIndexedAnimationInterface_0(l_customGameLayer));
        if jexc != 0 { return 0; }
        l_maskRectangle: i64 = jr_aget(jr_aget(jgetf_rectangleArrayOfArrays(l_customGameLayer), jgetf_animation(jgetf_gdObject(l_customGameLayer))), l_frame);
        if jexc != 0 { return 0; }
        l_maskPoint: i64 = jm_getPoint_0(l_maskRectangle);
        if jexc != 0 { return 0; }
        l_viewPosition: i64 = jm_getViewPosition_0(l_customGameLayer);
        if jexc != 0 { return 0; }
        l_viewX: i64 = jm_getX_0(l_viewPosition);
        if jexc != 0 { return 0; }
        l_viewY: i64 = jm_getY_0(l_viewPosition);
        if jexc != 0 { return 0; }
        l_xCellPosition: i64 = jladd(ji(l_viewX + jm_getX_0(l_maskPoint)), jm_getWidth_0(l_maskRectangle));
        if jexc != 0 { return 0; }
        l_yCellPosition: i64 = jladd(ji(l_viewY + jm_getY_0(l_maskPoint)), jm_getHeight_0(l_maskRectangle));
        if jexc != 0 { return 0; }
        { return jm_getCellPositionAtXYNoThrow_2(jr_aget(l_geographicMapInterfaceArray, 0), l_xCellPosition, l_yCellPosition); }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__m_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 :: proc(this: i64, p_geographicMapInterfaceArray: i64, p_geographicMapCellTypeArray: i64, p_velocityProperties: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_geographicMapCellTypeArray: i64 = p_geographicMapCellTypeArray;
    l_velocityProperties: i64 = p_velocityProperties;
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_geographicMapCellPositionList: i64 = GeographicMapTopViewMaskGameLayerBehavior__uget_unsafeGeographicMapCellPositionList(this);
        jm_get_5(this, l_geographicMapInterfaceArray, l_geographicMapCellPositionList, l_layer, l_x, l_y);
        if jexc != 0 { return 0; }
        l_geographicMapCellPosition: i64 = jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5(this, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPositionList, l_velocityProperties, l_layer);
        if jexc != 0 { return 0; }
        if jt(jb(l_geographicMapCellPosition == SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            { return SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION(); }
        } else {
        }
        { return l_geographicMapCellPosition; }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__m_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 :: proc(this: i64, p_geographicMapInterfaceArray: i64, p_geographicMapCellTypeArray: i64, p_geographicMapCellPositionList: i64, p_velocityProperties: i64, p_layer: i64) -> i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_geographicMapCellTypeArray: i64 = p_geographicMapCellTypeArray;
    l_geographicMapCellPositionList: i64 = p_geographicMapCellPositionList;
    l_velocityProperties: i64 = p_velocityProperties;
    l_layer: i64 = p_layer;
        jm_clear_0(GeographicMapTopViewMaskGameLayerBehavior__uget_unsafePossibleGeographicMapCellPositionList(this));
        if jexc != 0 { return 0; }
        if jt(jb(jm_size_0(l_geographicMapCellPositionList) > 0)) {
            l_size: i64 = jm_size_0(l_geographicMapCellPositionList);
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0;
                jfirst_N69872 := true;
                for {
                    if !jfirst_N69872 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N69872 = false;
                    if !jt(jb(l_index < l_size)) { break; }
                l_possibleStepGeographicMapCellPosition: i64 = jm_get_1(l_geographicMapCellPositionList, l_index);
                if jexc != 0 { break; }
                l_tiledLayer: i64 = jm_getAllBinaryTiledLayer_0(jr_aget(l_geographicMapInterfaceArray, 0));
                if jexc != 0 { break; }
                if jt(jb(jt(jb(jt(jb(jt(jb(jm_getColumn_0(l_possibleStepGeographicMapCellPosition) > 0)) && jt(jb(jm_getRow_0(l_possibleStepGeographicMapCellPosition) > 0)))) && jt(jb(jm_getColumn_0(l_possibleStepGeographicMapCellPosition) < jm_getColumns_0(l_tiledLayer))))) && jt(jb(jm_getRow_0(l_possibleStepGeographicMapCellPosition) < jm_getRows_0(l_tiledLayer))))) {
                    jm_getCellTypeAt_3(GeographicMapTopViewMaskGameLayerBehavior__uget_geographicMapBehavior(this), l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition);
                    if jexc != 0 { break; }
                    l_hasSolidBlock: i64 = jm_hasSolidBlock_2(this, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray);
                    if jexc != 0 { break; }
                    l_hasOffMap: i64 = jm_isOffMap_2(this, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray);
                    if jexc != 0 { break; }
                    if jt(jb(jt(l_hasSolidBlock) || jt(l_hasOffMap))) {
                        { return SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION(); }
                    } else {
                        jm_add_1(GeographicMapTopViewMaskGameLayerBehavior__uget_unsafePossibleGeographicMapCellPositionList(this), l_possibleStepGeographicMapCellPosition);
                        if jexc != 0 { break; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            if jt(jb(jm_size_0(GeographicMapTopViewMaskGameLayerBehavior__uget_unsafePossibleGeographicMapCellPositionList(this)) > 0)) {
                { return jm_get_1(GeographicMapTopViewMaskGameLayerBehavior__uget_unsafePossibleGeographicMapCellPositionList(this), 0); }
            }
        } else {
        }
        { return SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION(); }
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
        if jt(jb(l_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            l_topViewCharacterInterface: i64 = (l_layer);
            jm_terrainMove_4(l_topViewCharacterInterface, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_x, l_y);
            if jexc != 0 { return 0; }
        } else {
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
        l_geographicMapCellPosition: i64 = jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(this, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y);
        if jexc != 0 { return 0; }
        jm_moveAndLand_7(this, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer, l_x, l_y);
        if jexc != 0 { return 0; }
        if jt(jb(l_geographicMapCellPosition == SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            { return 0; }
        } else {
            { return 1; }
        }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__m_left_4 :: proc(this: i64, p_geographicMapInterfaceArray: i64, p_geographicMapCellTypeArray: i64, p_velocityProperties: i64, p_layer: i64) -> i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_geographicMapCellTypeArray: i64 = p_geographicMapCellTypeArray;
    l_velocityProperties: i64 = p_velocityProperties;
    l_layer: i64 = p_layer;
        l_geographicMapCellPosition: i64 = jm_getLeftPosition_2(this, l_geographicMapInterfaceArray, l_layer);
        if jexc != 0 { return 0; }
        if jt(jb(l_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            l_possibleStepGeographicMapCellPosition: i64 = jm_getAt_2(jm_getGeographicMapCellPositionFactory_0(jr_aget(l_geographicMapInterfaceArray, 0)), jm_getColumn_0(l_geographicMapCellPosition), ji(jm_getRow_0(l_geographicMapCellPosition) - 1));
            if jexc != 0 { return 0; }
            jm_getCellTypeAt_3(GeographicMapTopViewMaskGameLayerBehavior__uget_geographicMapBehavior(this), l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition);
            if jexc != 0 { return 0; }
            l_hasSolidBlock: i64 = jm_hasSolidBlock_2(this, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray);
            if jexc != 0 { return 0; }
            l_topViewCharacterInterface: i64 = (l_layer);
            if jt(l_hasSolidBlock) {
                if jt(GeographicMapTopViewMaskGameLayerBehavior__uget_autoStepBlocks(this)) {
                    jm_leftp_0(l_topViewCharacterInterface);
                    if jexc != 0 { return 0; }
                } else {
                    jm_setint_1(jm_getVelocityXBasicDecimalP_0(l_velocityProperties), 0);
                    if jexc != 0 { return 0; }
                }
            } else {
                jm_leftp_0(l_topViewCharacterInterface);
                if jexc != 0 { return 0; }
            }
        }
    return 0;
}
GeographicMapTopViewMaskGameLayerBehavior__m_right_4 :: proc(this: i64, p_geographicMapInterfaceArray: i64, p_geographicMapCellTypeArray: i64, p_velocityProperties: i64, p_layer: i64) -> i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_geographicMapCellTypeArray: i64 = p_geographicMapCellTypeArray;
    l_velocityProperties: i64 = p_velocityProperties;
    l_layer: i64 = p_layer;
        l_geographicMapCellPosition: i64 = jm_getRightPosition_2(this, l_geographicMapInterfaceArray, l_layer);
        if jexc != 0 { return 0; }
        if jt(jb(l_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            l_possibleStepGeographicMapCellPosition: i64 = jm_getAt_2(jm_getGeographicMapCellPositionFactory_0(jr_aget(l_geographicMapInterfaceArray, 0)), jm_getColumn_0(l_geographicMapCellPosition), ji(jm_getRow_0(l_geographicMapCellPosition) - 1));
            if jexc != 0 { return 0; }
            jm_getCellTypeAt_3(GeographicMapTopViewMaskGameLayerBehavior__uget_geographicMapBehavior(this), l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition);
            if jexc != 0 { return 0; }
            l_hasSolidBlock: i64 = jm_hasSolidBlock_2(this, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray);
            if jexc != 0 { return 0; }
            l_topViewCharacterInterface: i64 = (l_layer);
            if jt(l_hasSolidBlock) {
                if jt(GeographicMapTopViewMaskGameLayerBehavior__uget_autoStepBlocks(this)) {
                    jm_rightp_0(l_topViewCharacterInterface);
                    if jexc != 0 { return 0; }
                } else {
                    jm_setint_1(jm_getVelocityXBasicDecimalP_0(l_velocityProperties), 0);
                    if jexc != 0 { return 0; }
                }
            } else {
                jm_rightp_0(l_topViewCharacterInterface);
                if jexc != 0 { return 0; }
            }
        }
    return 0;
}

