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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.map

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/javax/microedition/lcdui/game/TiledLayer.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryJ2METiledLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeatureFactory.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/CustomMapGeneratorBaseFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackFrictionProperties.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.dart';
import 'package:allbinary/org/allbinary/time/GameTickTimeDelayHelperFactory.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/mapeditor/core/Animation.dart';
import 'package:allbinary/org/mapeditor/core/Frame.dart';
import 'package:allbinary/org/mapeditor/core/Tile.dart';
import 'package:allbinary/org/mapeditor/core/TileLayer.dart';
import 'package:allbinary/org/mapeditor/core/TileSet.dart';
import 'package:allbinary/org/mapeditor/core/TiledMap.dart';

class GDGeographicMap extends RaceTrackGeographicMap {
    late TiledMap map;
    late List<int> animationTileIndexArray;
    late List<int> startTimeFrameArray;
    late List<int> currentFrameArray;
    late List<Animation?> animationArray;

    // Java field initializers run after the base constructor
    void initFieldsGDGeographicMap() {
    
    
    
    
    
    }
    

    GDGeographicMap(AllBinaryTiledLayerFactoryInterface tiledLayerFactoryInterface, TileLayer tileLayer, List<int> cellTypeIdToGeographicMapCellType, TiledMap map, Image tileSetImage, GeographicMapCellTypeFactory geographicMapCellTypeFactory, BasicColor foregroundColor, BasicColor backgroundColor, BasicColor debugColor, CustomMapGeneratorBaseFactory customMapGeneratorBaseFactory) : super(RaceTrackInfo(SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId()), jstr(SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId())), RaceTrackFrictionProperties(0, 0), foregroundColor, backgroundColor, 0, 0, 0), RaceTrackData(SmallIntegerSingletonFactory.getInstance().getAt(0), map.getTileWidth(), map.getTileHeight(), map.getTileWidth() ~/ 4, map.getTileHeight() ~/ 4, cellTypeIdToGeographicMapCellType, tileLayer.getMapArray()), tiledLayerFactoryInterface, SimpleGeographicMapCellPositionFactory(), GeographicMapCellPositionBaseFactory(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory) {
        this.initFieldsGDGeographicMap();
        
        this.map = map;
        final BasicArrayList tileList = BasicArrayListD();
        this.createAnimationTiles(tileList);
        final int size = tileList.size();
        this.animationTileIndexArray = jTagJavaArray('INT', List<int>.filled(size, 0));
        this.startTimeFrameArray = jTagJavaArray('LONG', List<int>.filled(size, 0));
        this.currentFrameArray = jTagJavaArray('INT', List<int>.filled(size, 0));
        this.animationArray = List<Animation?>.filled(size, null);
        this.setAnimations(tileList);
    }
    

    TiledMap getMap() {
        return this.map;
    }
    

    void createAnimationTiles(BasicArrayList tileList) {
        final BasicArrayList tileSetList = this.map.getTileSets();
        final int size = tileSetList.size();
        if (size > 0) {
            late TileSet tileSet;
            late Tile tile;
            late Animation animation;
            int tileCount = 0;
            for (int index = 0; index < size; index++) {
                tileSet = jJavaCast<TileSet>(tileSetList.get(index));
                tileCount = tileSet.getTilecount();
                for (int index2 = 0; index2 < tileCount; index2++) {
                    tile = tileSet.getTile(index2);
                    animation = tile.getAnimation();
                    if (!identical(animation, Animation.NULL_ANIMATION)) {
                        tileList.add(tile);
                    }
                }
            }
        }
    }
    

    void setAnimations(BasicArrayList tileList) {
        final Features features = Features.getInstance();
        final OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            return;
        }
        final int size = tileList.size();
        int animationTileIndex = 0;
        final String CREATING_ANIMATION_TILE = "Creating AnimationTile: ";
        late Tile tile;
        late Animation animation;
        final AllBinaryJ2METiledLayer allBinaryJ2METiledLayer = jJavaCast<AllBinaryJ2METiledLayer>(this.getAllBinaryTiledLayer());
        final TiledLayer tiledLayer = allBinaryJ2METiledLayer.getTiledLayer();
        for (int index = 0; index < size; index++) {
            tile = jJavaCast<Tile>(tileList.get(index));
            animationTileIndex = tiledLayer.createAnimatedTile(tile.getId());
            this.logUtil.putF(jstr(CREATING_ANIMATION_TILE) + jstr(animationTileIndex), this, this.commonStrings.PROCESS);
            this.animationArray[index] = (animation = tile.getAnimation());
            this.animationTileIndexArray[index] = animationTileIndex;
            allBinaryJ2METiledLayer.updateCells((jJavaCast<TileLayer>(this.map.getLayer(0))).getMapArray(), (jJavaCast<Frame>(animation.getFrame().get(0))).getTileid(), animationTileIndex);
        }
    }
    

    void update() {
        final Features features = Features.getInstance();
        final OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            return;
        }
        final int startTime = GameTickTimeDelayHelperFactory.getInstance().startTime;
        final int size = this.animationArray.length;
        late Animation animation;
        late Frame frame;
        final TiledLayer tiledLayer = (jJavaCast<AllBinaryJ2METiledLayer>(this.getAllBinaryTiledLayer())).getTiledLayer();
        for (int index = 0; index < size; index++) {
            animation = ((this.animationArray[index] as dynamic) as Animation);
            frame = jJavaCast<Frame>(animation.getFrame().get(this.currentFrameArray[index]));
            if (startTime - (this.startTimeFrameArray[index] as int) > frame.getDuration()) {
                this.startTimeFrameArray[index] = startTime;
                tiledLayer.setAnimatedTile(this.animationTileIndexArray[index], frame.getTileid());
                if (jint(this.currentFrameArray[index] + 1) < animation.getFrame().size()) {
                    this.currentFrameArray[index] = jint(this.currentFrameArray[index] + 1);
                } else {
                    this.currentFrameArray[index] = 0;
                }
            }
        }
    }
    

    @override
    void reset() {
        final dynamic allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        final int lastHeight = GameTickDisplayInfoSingleton.getInstance().getLastHeight();
        final int y = jint(-lastHeight + (allBinaryTiledLayer.getHeight() as int));
        allBinaryTiledLayer.setPosition(0, jint(-y), allBinaryTiledLayer.getZP());
    }
    

    @override
    GeographicMapCellPosition getCellPositionAtXY(int x, int y) {
        final dynamic allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        return super.getCellPositionAtXY(jint(x + (allBinaryTiledLayer.getXP() as int)), jint(y + (allBinaryTiledLayer.getYP() as int)));
    }
    

    @override
    GeographicMapCellPosition getCellPositionAtXYNoThrow(int x, int y) {
        final dynamic allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        return super.getCellPositionAtXYNoThrow(jint(x + (allBinaryTiledLayer.getXP() as int)), jint(y + (allBinaryTiledLayer.getYP() as int)));
    }
}

