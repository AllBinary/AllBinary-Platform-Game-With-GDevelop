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
module org_allbinary_game_map_GDGeographicMap;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_TiledLayer;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_layer_AllBinaryJ2METiledLayer;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionBaseFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_AllBinaryTiledLayerFactoryInterface;
static import org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBaseFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackFrictionProperties;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_mapeditor_core_Animation;
static import org_mapeditor_core_Frame;
static import org_mapeditor_core_Tile;
static import org_mapeditor_core_TileLayer;
static import org_mapeditor_core_TileSet;
static import org_mapeditor_core_TiledMap;

class GDGeographicMap : org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias TiledLayer = javax_microedition_lcdui_game_TiledLayer.TiledLayer;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias AllBinaryJ2METiledLayer = org_allbinary_game_layer_AllBinaryJ2METiledLayer.AllBinaryJ2METiledLayer;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias GameTickDisplayInfoSingleton = org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellPositionBaseFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionBaseFactory.GeographicMapCellPositionBaseFactory;
    alias GeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory;
    alias SimpleGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory.SimpleGeographicMapCellPositionFactory;
    alias AllBinaryTiledLayerFactoryInterface = org_allbinary_media_graphics_geography_map_racetrack_AllBinaryTiledLayerFactoryInterface.AllBinaryTiledLayerFactoryInterface;
    alias CustomMapGeneratorBaseFactory = org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBaseFactory.CustomMapGeneratorBaseFactory;
    alias RaceTrackData = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData.RaceTrackData;
    alias RaceTrackFrictionProperties = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackFrictionProperties.RaceTrackFrictionProperties;
    alias RaceTrackGeographicMap = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap;
    alias RaceTrackInfo = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo.RaceTrackInfo;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias Animation = org_mapeditor_core_Animation.Animation;
    alias Frame = org_mapeditor_core_Frame.Frame;
    alias Tile = org_mapeditor_core_Tile.Tile;
    alias TileLayer = org_mapeditor_core_TileLayer.TileLayer;
    alias TileSet = org_mapeditor_core_TileSet.TileSet;
    alias TiledMap = org_mapeditor_core_TiledMap.TiledMap;
    private TiledMap map; alias map_jfield = map;
    private int[] animationTileIndexArray; alias animationTileIndexArray_jfield = animationTileIndexArray;
    private long[] startTimeFrameArray; alias startTimeFrameArray_jfield = startTimeFrameArray;
    private int[] currentFrameArray; alias currentFrameArray_jfield = currentFrameArray;
    private Animation[] animationArray; alias animationArray_jfield = animationArray;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap, "reset") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap, "reset").length > 0) alias reset = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap.reset;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap, "getCellPositionAtXY") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap, "getCellPositionAtXY").length > 0) alias getCellPositionAtXY = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap.getCellPositionAtXY;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap, "getCellPositionAtXYNoThrow") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap, "getCellPositionAtXYNoThrow").length > 0) alias getCellPositionAtXYNoThrow = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap.getCellPositionAtXYNoThrow;
    

    this(AllBinaryTiledLayerFactoryInterface tiledLayerFactoryInterface, TileLayer tileLayer, int[] cellTypeIdToGeographicMapCellType, TiledMap map, Image tileSetImage, GeographicMapCellTypeFactory geographicMapCellTypeFactory, BasicColor foregroundColor, BasicColor backgroundColor, BasicColor debugColor, CustomMapGeneratorBaseFactory customMapGeneratorBaseFactory)
    {
        super(new RaceTrackInfo(SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId()), jstr(SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId())), new RaceTrackFrictionProperties(0, 0), foregroundColor, backgroundColor, 0, 0, 0), new RaceTrackData(SmallIntegerSingletonFactory.getInstance().getAt(0), map.getTileWidth(), map.getTileHeight(), map.getTileWidth() / 4, map.getTileHeight() / 4, cellTypeIdToGeographicMapCellType, tileLayer.getMapArray()), tiledLayerFactoryInterface, new SimpleGeographicMapCellPositionFactory(), new GeographicMapCellPositionBaseFactory(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory);
        this.map = map;
        BasicArrayList tileList = new BasicArrayListD();
        this.createAnimationTiles(tileList);
        int size = tileList.size();
        this.animationTileIndexArray = jnewArray!(int[])(size);
        this.startTimeFrameArray = jnewArray!(long[])(size);
        this.currentFrameArray = jnewArray!(int[])(size);
        this.animationArray = jnewArray!(Animation[])(size);
        this.setAnimations(tileList);
    }
    

    TiledMap getMap()
    {
        return this.map;
    }
    

    void createAnimationTiles(BasicArrayList tileList)
    {
        BasicArrayList tileSetList = this.map.getTileSets();
        int size = tileSetList.size();
        if (size > 0) {
            TileSet tileSet;
            Tile tile;
            Animation animation;
            int tileCount;
            for (int index = 0; index < size; index++) {
                tileSet = jcast!(TileSet)(tileSetList.get(index));
                tileCount = tileSet.getTilecount();
                for (int index2 = 0; index2 < tileCount; index2++) {
                    tile = tileSet.getTile(index2);
                    animation = tile.getAnimation();
                    if (animation !is Animation.NULL_ANIMATION) {
                        tileList.add(tile);
                    }
                }
            }
        }
    }
    

    void setAnimations(BasicArrayList tileList)
    {
        Features features = Features.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            return;
        }
        int size = tileList.size();
        int animationTileIndex;
        string CREATING_ANIMATION_TILE = "Creating AnimationTile: ";
        Tile tile;
        Animation animation;
        AllBinaryJ2METiledLayer allBinaryJ2METiledLayer = jcast!(AllBinaryJ2METiledLayer)(this.getAllBinaryTiledLayer());
        TiledLayer tiledLayer = allBinaryJ2METiledLayer.getTiledLayer();
        for (int index = 0; index < size; index++) {
            tile = jcast!(Tile)(tileList.get(index));
            animationTileIndex = tiledLayer.createAnimatedTile(tile.getId());
            this.logUtil.putF(jstr(CREATING_ANIMATION_TILE) ~ jstr(animationTileIndex), this, this.commonStrings.PROCESS);
            this.animationArray[index] = (animation = tile.getAnimation());
            this.animationTileIndexArray[index] = animationTileIndex;
            allBinaryJ2METiledLayer.updateCells((jcast!(TileLayer)(this.map.getLayer(0))).getMapArray(), (jcast!(Frame)(animation.getFrame().get(0))).getTileid(), animationTileIndex);
        }
    }
    

    void update()
    {
        Features features = Features.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            return;
        }
        long startTime = GameTickTimeDelayHelperFactory.getInstance().startTime;
        int size = cast(int) this.animationArray.length;
        Animation animation;
        Frame frame;
        TiledLayer tiledLayer = (jcast!(AllBinaryJ2METiledLayer)(this.getAllBinaryTiledLayer())).getTiledLayer();
        for (int index = 0; index < size; index++) {
            animation = jcast!(Animation)(this.animationArray[index]);
            frame = jcast!(Frame)(animation.getFrame().get(this.currentFrameArray[index]));
            if (startTime - this.startTimeFrameArray[index] > cast(long) (frame.getDuration())) {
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
    

    override void reset()
    {
        AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        int lastHeight = GameTickDisplayInfoSingleton.getInstance().getLastHeight();
        int y = -lastHeight + allBinaryTiledLayer.getHeight();
        allBinaryTiledLayer.setPosition(0, -y, allBinaryTiledLayer.getZP());
    }
    

    override GeographicMapCellPosition getCellPositionAtXY(int x, int y)
    {
        AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        return super.getCellPositionAtXY(x + allBinaryTiledLayer.getXP(), y + allBinaryTiledLayer.getYP());
    }
    

    override GeographicMapCellPosition getCellPositionAtXYNoThrow(int x, int y)
    {
        AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        return super.getCellPositionAtXYNoThrow(x + allBinaryTiledLayer.getXP(), y + allBinaryTiledLayer.getYP());
    }
}

