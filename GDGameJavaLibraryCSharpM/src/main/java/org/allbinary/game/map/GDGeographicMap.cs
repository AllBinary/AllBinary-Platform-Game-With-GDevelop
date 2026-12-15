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

using System;
using System.Linq;
using Image = javax.microedition.lcdui.Image;
using TiledLayer = javax.microedition.lcdui.game.TiledLayer;
using Features = org.allbinary.game.configuration.feature.Features;
using AllBinaryJ2METiledLayer = org.allbinary.game.layer.AllBinaryJ2METiledLayer;
using AllBinaryTiledLayer = org.allbinary.game.layer.AllBinaryTiledLayer;
using BasicColor = org.allbinary.graphics.color.BasicColor;
using GameTickDisplayInfoSingleton = org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
using OpenGLFeatureFactory = org.allbinary.graphics.opengles.OpenGLFeatureFactory;
//using CommonStrings = org.allbinary.@string.CommonStrings;
//using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using SmallIntegerSingletonFactory = org.allbinary.logic.math.SmallIntegerSingletonFactory;
using GeographicMapCellPosition = org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
using GeographicMapCellPositionBaseFactory = org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory;
using GeographicMapCellTypeFactory = org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory;
using SimpleGeographicMapCellPositionFactory = org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory;
using AllBinaryTiledLayerFactoryInterface = org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface;
using CustomMapGeneratorBaseFactory = org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory;
using RaceTrackData = org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData;
using RaceTrackFrictionProperties = org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties;
using RaceTrackGeographicMap = org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap;
using RaceTrackInfo = org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo;
using GameTickTimeDelayHelperFactory = org.allbinary.time.GameTickTimeDelayHelperFactory;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using Animation = org.mapeditor.core.Animation;
using Frame = org.mapeditor.core.Frame;
using Tile = org.mapeditor.core.Tile;
using TileLayer = org.mapeditor.core.TileLayer;
using TileSet = org.mapeditor.core.TileSet;
using TiledMap = org.mapeditor.core.TiledMap;

namespace org.allbinary.game.map;

public class GDGeographicMap : RaceTrackGeographicMap
{
    private readonly TiledMap map;
    private readonly int[] animationTileIndexArray;
    private readonly long[] startTimeFrameArray;
    private readonly int[] currentFrameArray;
    private readonly Animation[] animationArray;
    public GDGeographicMap(AllBinaryTiledLayerFactoryInterface tiledLayerFactoryInterface, TileLayer tileLayer, int[] cellTypeIdToGeographicMapCellType, TiledMap map, Image tileSetImage, GeographicMapCellTypeFactory geographicMapCellTypeFactory, BasicColor foregroundColor, BasicColor backgroundColor, BasicColor debugColor, CustomMapGeneratorBaseFactory customMapGeneratorBaseFactory) : base(new RaceTrackInfo(SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId()), SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId()).ToString(), new RaceTrackFrictionProperties(0, 0), foregroundColor, backgroundColor, 0, 0, 0), new RaceTrackData(SmallIntegerSingletonFactory.getInstance().getAt(0), map.getTileWidth(), map.getTileHeight(), map.getTileWidth() / 4, map.getTileHeight() / 4, cellTypeIdToGeographicMapCellType, tileLayer.getMapArray()), tiledLayerFactoryInterface, new SimpleGeographicMapCellPositionFactory(), new GeographicMapCellPositionBaseFactory(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory)
    {
        // Constructor invocation emitted in the initializer.
        this.map = map;
        BasicArrayList tileList = new BasicArrayListD();
        this.createAnimationTiles(tileList);
        int size = tileList.size();
        this.animationTileIndexArray = new int[size];
        this.startTimeFrameArray = new long[size];
        this.currentFrameArray = new int[size];
        this.animationArray = new Animation[size];
        this.setAnimations(tileList);
    }

    public virtual TiledMap getMap()
    {
        return this.map;
    }

    public virtual void createAnimationTiles(BasicArrayList tileList)
    {
        BasicArrayList tileSetList = this.map.getTileSets();
        int size = tileSetList.size();
        if (size > 0) {
            TileSet tileSet = null;
            Tile tile = null;
            Animation animation = null;
            int tileCount = 0;
            for (int index = 0; index < size; index++) {
                tileSet = ((TileSet) tileSetList.get(index));
                tileCount = tileSet.getTilecount();
                for (int index2 = 0; index2 < tileCount; index2++) {
                    tile = tileSet.getTile(index2);
                    animation = tile.getAnimation();
                    if (animation != Animation.NULL_ANIMATION) {
                        tileList.add(tile);
                    }
                }
            }
        }
    }

    public virtual void setAnimations(BasicArrayList tileList)
    {
        Features features = Features.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            return;
        }
        int size = tileList.size();
        int animationTileIndex = 0;
        string CREATING_ANIMATION_TILE = "Creating AnimationTile: ";
        Tile tile = null;
        Animation animation = null;
        AllBinaryJ2METiledLayer allBinaryJ2METiledLayer = ((AllBinaryJ2METiledLayer) this.getAllBinaryTiledLayer());
        TiledLayer tiledLayer = allBinaryJ2METiledLayer.getTiledLayer();
        for (int index = 0; index < size; index++) {
            tile = ((Tile) tileList.get(index));
            animationTileIndex = tiledLayer.createAnimatedTile(tile.getId());
            this.logUtil.putF(CREATING_ANIMATION_TILE + animationTileIndex, this, this.commonStrings.PROCESS);
            animation = tile.getAnimation();
            this.animationArray[index] = animation;
            this.animationTileIndexArray[index] = animationTileIndex;
            allBinaryJ2METiledLayer.updateCells((((TileLayer) this.map.getLayer(0))).getMapArray(), (((Frame) animation.getFrame().get(0))).getTileid(), animationTileIndex);
        }
    }

    public virtual void update()
    {
        Features features = Features.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            return;
        }
        long startTime = GameTickTimeDelayHelperFactory.getInstance().startTime;
        int size = this.animationArray.Length;
        Animation animation = null;
        Frame frame = null;
        TiledLayer tiledLayer = (((AllBinaryJ2METiledLayer) this.getAllBinaryTiledLayer())).getTiledLayer();
        for (int index = 0; index < size; index++) {
            animation = ((Animation) this.animationArray[index]);
            frame = ((Frame) animation.getFrame().get(this.currentFrameArray[index]));
            if (startTime - this.startTimeFrameArray[index] > frame.getDuration()) {
                this.startTimeFrameArray[index] = startTime;
                tiledLayer.setAnimatedTile(this.animationTileIndexArray[index], frame.getTileid());
                if (this.currentFrameArray[index] + 1 < animation.getFrame().size()) {
                    this.currentFrameArray[index]++;
                } else {
                    this.currentFrameArray[index] = 0;
                }
            }
        }
    }

    public override void reset()
    {
        AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        int lastHeight = GameTickDisplayInfoSingleton.getInstance().getLastHeight();
        int y = -lastHeight + allBinaryTiledLayer.getHeight();
        allBinaryTiledLayer.setPosition(0, -y, allBinaryTiledLayer.getZP());
    }

    // throws Exception
    public override GeographicMapCellPosition getCellPositionAtXY(int x, int y)
    {
        AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        return base.getCellPositionAtXY(x + allBinaryTiledLayer.getXP(), y + allBinaryTiledLayer.getYP());
    }

    public override GeographicMapCellPosition getCellPositionAtXYNoThrow(int x, int y)
    {
        AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        return base.getCellPositionAtXYNoThrow(x + allBinaryTiledLayer.getXP(), y + allBinaryTiledLayer.getYP());
    }

}

