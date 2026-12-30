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
package org.allbinary.game.map;

import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.game.TiledLayer;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.layer.AllBinaryJ2METiledLayer;
import org.allbinary.game.layer.AllBinaryTiledLayer;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory;
import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory;
import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory;
import org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface;
import org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory;
import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData;
import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties;
import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap;
import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.mapeditor.core.Animation;
import org.mapeditor.core.Frame;
import org.mapeditor.core.Tile;
import org.mapeditor.core.TileLayer;
import org.mapeditor.core.TileSet;
import org.mapeditor.core.TiledMap;

class GDGeographicMap extends RaceTrackGeographicMap {
    private final map : TiledMap;
    private final animationTileIndexArray : haxe.ds.Vector<Int>;
    private final startTimeFrameArray : haxe.ds.Vector<haxe.Int64>;
    private final currentFrameArray : haxe.ds.Vector<Int>;
    private final animationArray : haxe.ds.Vector<Animation>;
    public function new(tiledLayerFactoryInterface : AllBinaryTiledLayerFactoryInterface, tileLayer : TileLayer, cellTypeIdToGeographicMapCellType : haxe.ds.Vector<Int>, map : TiledMap, tileSetImage : Image, geographicMapCellTypeFactory : GeographicMapCellTypeFactory, foregroundColor : BasicColor, backgroundColor : BasicColor, debugColor : BasicColor, customMapGeneratorBaseFactory : CustomMapGeneratorBaseFactory) {
        super(new RaceTrackInfo(SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId()), Std.string(SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId())), new RaceTrackFrictionProperties(0, 0), foregroundColor, backgroundColor, 0, 0, 0), new RaceTrackData(SmallIntegerSingletonFactory.getInstance().getAt(0), map.getTileWidth(), map.getTileHeight(), jre.lang.JavaNumber.divide(map.getTileWidth(), 4), jre.lang.JavaNumber.divide(map.getTileHeight(), 4), cellTypeIdToGeographicMapCellType, tileLayer.getMapArray()), tiledLayerFactoryInterface, new SimpleGeographicMapCellPositionFactory(), new GeographicMapCellPositionBaseFactory(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory);
        this.map = map;
        final tileList : BasicArrayList = new BasicArrayListD();
        this.createAnimationTiles(tileList);
        final size : Int = tileList.size();
        this.animationTileIndexArray = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) 0]);
        this.startTimeFrameArray = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) haxe.Int64.ofInt(0)]);
        this.currentFrameArray = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) 0]);
        this.animationArray = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) null]);
        this.setAnimations(tileList);
    }

    public function getMap() : TiledMap {
        return this.map;
    }

    public function createAnimationTiles(tileList : BasicArrayList) : Void {
        final tileSetList : BasicArrayList = this.map.getTileSets();
        final size : Int = tileSetList.size();
        if (size > 0) {
            var tileSet : TileSet = null;
            var tile : Tile = null;
            var animation : Animation = null;
            var tileCount : Int = 0;
            for (index in 0...size) {
                tileSet = (cast tileSetList.get(index) : TileSet);
                tileCount = tileSet.getTilecount();
                for (index2 in 0...tileCount) {
                    tile = tileSet.getTile(index2);
                    animation = tile.getAnimation();
                    if (animation != Animation.NULL_ANIMATION) {
                        tileList.add(tile);
                    }
                }
            }
        }
    }

    public function setAnimations(tileList : BasicArrayList) : Void {
        final features : Features = Features.getInstance();
        final openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            return;
        }
        final size : Int = tileList.size();
        var animationTileIndex : Int = 0;
        final CREATING_ANIMATION_TILE : String = "Creating AnimationTile: ";
        var tile : Tile = null;
        var animation : Animation = null;
        final allBinaryJ2METiledLayer : AllBinaryJ2METiledLayer = (cast this.getAllBinaryTiledLayer() : AllBinaryJ2METiledLayer);
        final tiledLayer : TiledLayer = allBinaryJ2METiledLayer.getTiledLayer();
        for (index in 0...size) {
            tile = (cast tileList.get(index) : Tile);
            animationTileIndex = tiledLayer.createAnimatedTile(tile.getId());
            this.logUtil.putF(CREATING_ANIMATION_TILE + animationTileIndex, this, this.commonStrings.PROCESS);
            { var jta_N69120 = this.animationArray; var jti_N69120 : Int = index; jta_N69120[jti_N69120] = (animation = tile.getAnimation()); };
            this.animationTileIndexArray[index] = animationTileIndex;
            allBinaryJ2METiledLayer.updateCells(((cast this.map.getLayer(0) : TileLayer)).getMapArray(), ((cast animation.getFrame().get(0) : Frame)).getTileid(), animationTileIndex);
        }
    }

    public function update() : Void {
        final features : Features = Features.getInstance();
        final openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            return;
        }
        final startTime : haxe.Int64 = GameTickTimeDelayHelperFactory.getInstance().startTime;
        final size : Int = this.animationArray.length;
        var animation : Animation = null;
        var frame : Frame = null;
        final tiledLayer : TiledLayer = ((cast this.getAllBinaryTiledLayer() : AllBinaryJ2METiledLayer)).getTiledLayer();
        for (index in 0...size) {
            animation = (cast this.animationArray[index] : Animation);
            frame = (cast animation.getFrame().get(this.currentFrameArray[index]) : Frame);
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

    public override function reset() : Void {
        final allBinaryTiledLayer : AllBinaryTiledLayer = this.getAllBinaryTiledLayer();
        final lastHeight : Int = GameTickDisplayInfoSingleton.getInstance().getLastHeight();
        final y : Int = -lastHeight + allBinaryTiledLayer.getHeight();
        allBinaryTiledLayer.setPosition(0, -y, allBinaryTiledLayer.getZP());
    }

    // throws Exception
    public override function getCellPositionAtXY(x : Int, y : Int) : GeographicMapCellPosition {
        final allBinaryTiledLayer : AllBinaryTiledLayer = this.getAllBinaryTiledLayer();
        return super.getCellPositionAtXY(x + allBinaryTiledLayer.getXP(), y + allBinaryTiledLayer.getYP());
    }

    public override function getCellPositionAtXYNoThrow(x : Int, y : Int) : GeographicMapCellPosition {
        final allBinaryTiledLayer : AllBinaryTiledLayer = this.getAllBinaryTiledLayer();
        return super.getCellPositionAtXYNoThrow(x + allBinaryTiledLayer.getXP(), y + allBinaryTiledLayer.getYP());
    }

}

