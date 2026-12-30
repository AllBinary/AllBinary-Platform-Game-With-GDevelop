/*
 * 
 *Copyright (c) 2006 All Binary 
 *All Rights Reserved. 
 *Don't Duplicate or Distributed. 
 *Trade Secret Information 
 *For Internal Use Only 
 *Confidential 
 *Unpublished 
 * 
 *Created By: Travis Berthelot 
 *Date: August 6, 2006 
 * 
 * 
 *Modified By         When       ? 
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.map

::GDGeographicMap <- class(::RaceTrackGeographicMap) {
    static jclassname = "GDGeographicMap";
    static jpackage = "org.allbinary.game.map";
    static jinterfaces = " ";
    map = null;
    animationTileIndexArray = null;
    startTimeFrameArray = null;
    currentFrameArray = null;
    animationArray = null;

    function initFields_GDGeographicMap() {
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_GDGeographicMap_10(tiledLayerFactoryInterface, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, geographicMapCellTypeFactory, foregroundColor, backgroundColor, debugColor, customMapGeneratorBaseFactory) {
        ::RaceTrackGeographicMap.jinit_RaceTrackGeographicMap_7.call(this, ::RaceTrackInfo().jinit_RaceTrackInfo_8(::SmallIntegerSingletonFactory.getInstance_0().getAt_1(tileLayer.getId_0()), ::jcall(::SmallIntegerSingletonFactory.getInstance_0().getAt_1(tileLayer.getId_0()), "toString_0"), ::RaceTrackFrictionProperties().jinit_RaceTrackFrictionProperties_2(0, 0), foregroundColor, backgroundColor, 0, 0, 0), ::RaceTrackData().jinit_RaceTrackData_7(::SmallIntegerSingletonFactory.getInstance_0().getAt_1(0), map.getTileWidth_0(), map.getTileHeight_0(), (map.getTileWidth_0() / 4), (map.getTileHeight_0() / 4), cellTypeIdToGeographicMapCellType, tileLayer.getMapArray_0()), tiledLayerFactoryInterface, ::SimpleGeographicMapCellPositionFactory().jinit_SimpleGeographicMapCellPositionFactory_0(), ::GeographicMapCellPositionBaseFactory().jinit_GeographicMapCellPositionBaseFactory_0(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory);
        this.initFields_GDGeographicMap();
        this.map = map;
        local tileList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.createAnimationTiles_1(tileList);
        local size = tileList.size_0();
        this.animationTileIndexArray = ::jnewarray(size, 0);
        this.startTimeFrameArray = ::jnewarray(size, 0);
        this.currentFrameArray = ::jnewarray(size, 0);
        this.animationArray = ::jnewarray(size, null);
        this.setAnimations_1(tileList);
        return this;
    }
    

    function getMap_0() {
        return this.map;
    }
    

    function createAnimationTiles_1(tileList) {
        local tileSetList = this.map.getTileSets_0();
        local size = tileSetList.size_0();
        if ((size > 0)) {
            local tileSet = null;
            local tile = null;
            local animation = null;
            local tileCount = 0;
            for (local index = 0; (index < size); index++) {
                tileSet = tileSetList.get_1(index);
                tileCount = tileSet.getTilecount_0();
                for (local index2 = 0; (index2 < tileCount); index2++) {
                    tile = tileSet.getTile_1(index2);
                    animation = tile.getAnimation_0();
                    if ((animation != ::Animation.staticGet_NULL_ANIMATION())) {
                        tileList.add_1(tile);
                    }
                }
            }
        }
    }
    

    function setAnimations_1(tileList) {
        local features = ::Features.getInstance_0();
        local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        if ((features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature_1(openGLFeatureFactory.OPENGL_3D))) {
            return;
        }
        local size = tileList.size_0();
        local animationTileIndex = 0;
        local CREATING_ANIMATION_TILE = "Creating AnimationTile: ";
        local tile = null;
        local animation = null;
        local allBinaryJ2METiledLayer = this.getAllBinaryTiledLayer_0();
        local tiledLayer = allBinaryJ2METiledLayer.getTiledLayer_0();
        for (local index = 0; (index < size); index++) {
            tile = tileList.get_1(index);
            animationTileIndex = tiledLayer.createAnimatedTile_1(tile.getId_0());
            this.logUtil.putF_3((CREATING_ANIMATION_TILE + ::jstr(animationTileIndex)), this, this.commonStrings.PROCESS);
            { let jan1 = this.animationArray; let jix1 = index; animation = tile.getAnimation_0(); let jv = animation; jan1[jix1] = jv };
            this.animationTileIndexArray[index] = animationTileIndex;
            allBinaryJ2METiledLayer.updateCells_3((this.map.getLayer_1(0)).getMapArray_0(), (animation.getFrame_0().get_1(0)).getTileid_0(), animationTileIndex);
        }
    }
    

    function update_0() {
        local features = ::Features.getInstance_0();
        local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        if ((features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature_1(openGLFeatureFactory.OPENGL_3D))) {
            return;
        }
        local startTime = ::GameTickTimeDelayHelperFactory.getInstance_0().startTime;
        local size = this.animationArray.len();
        local animation = null;
        local frame = null;
        local tiledLayer = (this.getAllBinaryTiledLayer_0()).getTiledLayer_0();
        for (local index = 0; (index < size); index++) {
            animation = this.animationArray[index];
            frame = animation.getFrame_0().get_1(this.currentFrameArray[index]);
            if (((startTime - this.startTimeFrameArray[index]) > frame.getDuration_0())) {
                this.startTimeFrameArray[index] = startTime;
                tiledLayer.setAnimatedTile_2(this.animationTileIndexArray[index], frame.getTileid_0());
                if ((::jint(this.currentFrameArray[index] + 1) < animation.getFrame_0().size_0())) {
                    this.currentFrameArray[index] += (this.currentFrameArray[index] != 2147483647 ? 1 : -4294967295);
                } else {
                    this.currentFrameArray[index] = 0;
                }
            }
        }
    }
    

    function reset_0() {
        local allBinaryTiledLayer = this.getAllBinaryTiledLayer_0();
        local lastHeight = ::GameTickDisplayInfoSingleton.getInstance_0().getLastHeight_0();
        local y = ::jint(::jint(-lastHeight) + allBinaryTiledLayer.getHeight_0());
        allBinaryTiledLayer.setPosition_3(0, ::jint(-y), allBinaryTiledLayer.getZP_0());
    }
    

    function getCellPositionAtXY_2(x, y) {
        local allBinaryTiledLayer = this.getAllBinaryTiledLayer_0();
        return ::RaceTrackGeographicMap.getCellPositionAtXY_2.call(this, ::jint(x + allBinaryTiledLayer.getXP_0()), ::jint(y + allBinaryTiledLayer.getYP_0()));
    }
    

    function getCellPositionAtXYNoThrow_2(x, y) {
        local allBinaryTiledLayer = this.getAllBinaryTiledLayer_0();
        return ::RaceTrackGeographicMap.getCellPositionAtXYNoThrow_2.call(this, ::jint(x + allBinaryTiledLayer.getXP_0()), ::jint(y + allBinaryTiledLayer.getYP_0()));
    }
}


