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

class GDGeographicMap : RaceTrackGeographicMap
{
    TiledMap@ map_GDGeographicMap;
    int[]@ animationTileIndexArray_GDGeographicMap;
    int64[]@ startTimeFrameArray_GDGeographicMap;
    int[]@ currentFrameArray_GDGeographicMap;
    TiledAnimation@[]@ animationArray_GDGeographicMap;
    

    GDGeographicMap@ jinit_GDGeographicMap(AllBinaryTiledLayerFactoryInterface@ tiledLayerFactoryInterface, TileLayer@ tileLayer, int[]@ cellTypeIdToGeographicMapCellType, TiledMap@ map, Image@ tileSetImage, GeographicMapCellTypeFactory@ geographicMapCellTypeFactory, BasicColor@ foregroundColor, BasicColor@ backgroundColor, BasicColor@ debugColor, CustomMapGeneratorBaseFactory@ customMapGeneratorBaseFactory)
    {
        this.jinit_RaceTrackGeographicMap(RaceTrackInfo().jinit_RaceTrackInfo(SmallIntegerSingletonFactory::getInstance().getAt(tileLayer.getId()), SmallIntegerSingletonFactory::getInstance().getAt(tileLayer.getId()).toString(), RaceTrackFrictionProperties().jinit_RaceTrackFrictionProperties(0, 0), foregroundColor, backgroundColor, 0, 0, 0), RaceTrackData().jinit_RaceTrackData(SmallIntegerSingletonFactory::getInstance().getAt(0), map.getTileWidth(), map.getTileHeight(), map.getTileWidth() / 4, map.getTileHeight() / 4, cellTypeIdToGeographicMapCellType, tileLayer.getMapArray()), tiledLayerFactoryInterface, SimpleGeographicMapCellPositionFactory().jinit_SimpleGeographicMapCellPositionFactory(), GeographicMapCellPositionBaseFactory().jinit_GeographicMapCellPositionBaseFactory(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory);
        @this.map_GDGeographicMap = map;
        BasicArrayList@ tileList = BasicArrayListD().jinit_BasicArrayListD();
        this.createAnimationTiles(tileList);
        int size = tileList.size();
        @this.animationTileIndexArray_GDGeographicMap = array<int>(size);
        @this.startTimeFrameArray_GDGeographicMap = array<int64>(size);
        @this.currentFrameArray_GDGeographicMap = array<int>(size);
        @this.animationArray_GDGeographicMap = array<TiledAnimation@>(size);
        this.setAnimations(tileList);
        return this;
    }
    

    TiledMap@ getMap()
    {
        return this.map_GDGeographicMap;
    }
    

    void createAnimationTiles(BasicArrayList@ tileList)
    {
        BasicArrayList@ tileSetList = this.map_GDGeographicMap.getTileSets();
        int size = tileSetList.size();
        if (size > 0) {
            TileSet@ tileSet;
            Tile@ tile;
            TiledAnimation@ animation;
            int tileCount = 0;
            for (int index = 0; index < size; index++) {
                @tileSet = cast<TileSet>(tileSetList.get(index));
                tileCount = tileSet.getTilecount();
                for (int index2 = 0; index2 < tileCount; index2++) {
                    @tile = tileSet.getTile(index2);
                    @animation = tile.getAnimation();
                    if (animation !is TiledAnimation::NULL_ANIMATION) {
                        tileList.add(tile);
                    }
                }
            }
        }
    }
    

    void setAnimations(BasicArrayList@ tileList)
    {
        Features@ features = Features::getInstance();
        OpenGLFeatureFactory@ openGLFeatureFactory = OpenGLFeatureFactory::getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            return;
        }
        int size = tileList.size();
        int animationTileIndex = 0;
        string CREATING_ANIMATION_TILE = "Creating AnimationTile: ";
        Tile@ tile;
        TiledAnimation@ animation;
        AllBinaryJ2METiledLayer@ allBinaryJ2METiledLayer = cast<AllBinaryJ2METiledLayer>(this.getAllBinaryTiledLayer());
        TiledLayer@ tiledLayer = allBinaryJ2METiledLayer.getTiledLayer();
        for (int index = 0; index < size; index++) {
            @tile = cast<Tile>(tileList.get(index));
            animationTileIndex = tiledLayer.createAnimatedTile(tile.getId());
            this.logUtil.putF(CREATING_ANIMATION_TILE + jstr(animationTileIndex), this, this.commonStrings.PROCESS);
            @animation = tile.getAnimation();
            @this.animationArray_GDGeographicMap[index] = animation;
            this.animationTileIndexArray_GDGeographicMap[index] = animationTileIndex;
            auto jo1 = (cast<TileLayer>(this.map_GDGeographicMap.getLayer(0))).getMapArray(); allBinaryJ2METiledLayer.updateCells(jo1, (cast<Frame>(animation.getFrame().get(0))).getTileid(), animationTileIndex);
        }
    }
    

    void update()
    {
        Features@ features = Features::getInstance();
        OpenGLFeatureFactory@ openGLFeatureFactory = OpenGLFeatureFactory::getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            return;
        }
        int64 startTime = GameTickTimeDelayHelperFactory::getInstance().startTime;
        int size = int(this.animationArray_GDGeographicMap.length());
        TiledAnimation@ animation;
        Frame@ frame;
        TiledLayer@ tiledLayer = (cast<AllBinaryJ2METiledLayer>(this.getAllBinaryTiledLayer())).getTiledLayer();
        for (int index = 0; index < size; index++) {
            @animation = cast<TiledAnimation>(this.animationArray_GDGeographicMap[index]);
            @frame = cast<Frame>(animation.getFrame().get(this.currentFrameArray_GDGeographicMap[index]));
            if (startTime - this.startTimeFrameArray_GDGeographicMap[index] > int64(frame.getDuration())) {
                this.startTimeFrameArray_GDGeographicMap[index] = startTime;
                tiledLayer.setAnimatedTile(this.animationTileIndexArray_GDGeographicMap[index], frame.getTileid());
                if (this.currentFrameArray_GDGeographicMap[index] + 1 < animation.getFrame().size()) {
                    this.currentFrameArray_GDGeographicMap[index]++;
                } else {
                    this.currentFrameArray_GDGeographicMap[index] = 0;
                }
            }
        }
    }
    

    void reset()
    {
        AllBinaryTiledLayer@ allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        int lastHeight = GameTickDisplayInfoSingleton::getInstance().getLastHeight();
        int y = -lastHeight + allBinaryTiledLayer.getHeight();
        allBinaryTiledLayer.setPosition(0, -y, allBinaryTiledLayer.getZP());
    }
    

    GeographicMapCellPosition@ getCellPositionAtXY(int x, int y)
    {
        AllBinaryTiledLayer@ allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        return RaceTrackGeographicMap::getCellPositionAtXY(x + allBinaryTiledLayer.getXP(), y + allBinaryTiledLayer.getYP());
    }
    

    GeographicMapCellPosition@ getCellPositionAtXYNoThrow(int x, int y)
    {
        AllBinaryTiledLayer@ allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        return RaceTrackGeographicMap::getCellPositionAtXYNoThrow(x + allBinaryTiledLayer.getXP(), y + allBinaryTiledLayer.getYP());
    }
}

