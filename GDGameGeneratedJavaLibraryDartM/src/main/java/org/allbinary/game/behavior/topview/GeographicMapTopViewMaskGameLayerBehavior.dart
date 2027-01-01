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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.behavior.topview

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDCustomGameLayer.dart';
import 'package:allbinary/org/allbinary/game/physics/acceleration/GravityUtil.dart';
import 'package:allbinary/org/allbinary/game/physics/velocity/VelocityProperties.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/view/ViewPositionBase.dart';
import 'package:allbinary/org/allbinary/game/behavior/topview/GeographicMapTopViewLayerBehavior.dart';
import 'package:allbinary/org/allbinary/game/behavior/topview/TopViewCharacterInterface.dart';

class GeographicMapTopViewMaskGameLayerBehavior extends GeographicMapTopViewLayerBehavior {
    late LogUtil logUtil;
    late GravityUtil gravityUtil;
    late MultiGeographicMapBehavior geographicMapBehavior;
    late BasicArrayList unsafeGeographicMapCellPositionList;
    late BasicArrayList unsafePossibleGeographicMapCellPositionList;
    bool autoStepBlocks = false;

    // Java field initializers run after the base constructor
    void initFieldsGeographicMapTopViewMaskGameLayerBehavior() {
    this.logUtil = LogUtil.getInstance();
    this.gravityUtil = GravityUtil.getInstance();
    this.geographicMapBehavior = MultiGeographicMapBehavior();
    this.unsafeGeographicMapCellPositionList = BasicArrayListD();
    this.unsafePossibleGeographicMapCellPositionList = BasicArrayListD();
    
    }
    

    GeographicMapTopViewMaskGameLayerBehavior(int maxGravityActionIndex, bool autoStepBlocks, int offsetY) : super(maxGravityActionIndex) {
        this.initFieldsGeographicMapTopViewMaskGameLayerBehavior();
        
        this.autoStepBlocks = autoStepBlocks;
    }
    

    @override
    void gravity([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone]) {
        if (!identical(p3, jnone) && jMatchesJavaReference<VelocityProperties>(p0) && (p1 == null || jIsList(p1)) && (p2 == null || jIsList(p2)) && jMatchesJavaReference<GeographicMapCellPosition>(p3)) {
            this.gravity$4(p0, p1, p2, p3);
            return;
        }
        if (identical(p0, jnone)) {
            this.gravity$0();
            return;
        }
        throw JException('NoSuchMethodError', 'gravity');
    }

    void gravity$4(covariant VelocityProperties velocityProperties, covariant List<BasicGeographicMap?> geographicMapInterfaceArray, covariant List<GeographicMapCellType?> geographicMapCellTypeArray, covariant GeographicMapCellPosition geographicMapCellPosition) {
        if (!identical(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition);
            final bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                this.gravityUtil.process(velocityProperties, this.gravityUtil.GAME_GRAVITY_VELOCITY);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity();
                this.gravity();
            } else {
            }
        }
    }
    

    BasicArrayList get(List<BasicGeographicMap?> geographicMapInterfaceArray, BasicArrayList geographicMapCellPositionList, AllBinaryLayer layer, int x, int y) {
        final GDCustomGameLayer customGameLayer = ((layer as dynamic) as GDCustomGameLayer);
        final int frame = customGameLayer.getIndexedAnimationInterface().getFrame();
        final Rectangle maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation]![frame]!;
        final GPoint maskPoint = maskRectangle.getPoint();
        final dynamic viewPosition = customGameLayer.getViewPosition();
        final int viewX = viewPosition.getX();
        final int viewY = viewPosition.getY();
        final int xCellPosition = jint(viewX + (maskPoint.getX() as int) + -x);
        final int yCellPosition = jint(viewY + (maskPoint.getY() as int) + -y);
        final int x2CellPosition = jint(viewX + (maskPoint.getX() as int) + -x + (maskRectangle.getWidth() as int));
        final int y2CellPosition = jint(viewY + (maskPoint.getY() as int) + -y + (maskRectangle.getHeight() as int));
        return geographicMapInterfaceArray[0]!.getCellPositionAtNoThrow(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList);
    }
    

    GeographicMapCellPosition getLeftPosition(List<BasicGeographicMap?> geographicMapInterfaceArray, AllBinaryLayer layer) {
        final GDCustomGameLayer customGameLayer = ((layer as dynamic) as GDCustomGameLayer);
        final int frame = customGameLayer.getIndexedAnimationInterface().getFrame();
        final Rectangle maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation]![frame]!;
        final GPoint maskPoint = maskRectangle.getPoint();
        final dynamic viewPosition = customGameLayer.getViewPosition();
        final int viewX = viewPosition.getX();
        final int viewY = viewPosition.getY();
        final int xCellPosition = jint(viewX + (maskPoint.getX() as int));
        final int yCellPosition = jint(viewY + (maskPoint.getY() as int) + (maskRectangle.getHeight() as int));
        return geographicMapInterfaceArray[0]!.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition getRightPosition(List<BasicGeographicMap?> geographicMapInterfaceArray, AllBinaryLayer layer) {
        final GDCustomGameLayer customGameLayer = ((layer as dynamic) as GDCustomGameLayer);
        final int frame = customGameLayer.getIndexedAnimationInterface().getFrame();
        final Rectangle maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation]![frame]!;
        final GPoint maskPoint = maskRectangle.getPoint();
        final dynamic viewPosition = customGameLayer.getViewPosition();
        final int viewX = viewPosition.getX();
        final int viewY = viewPosition.getY();
        final int xCellPosition = jint(viewX + (maskPoint.getX() as int) + (maskRectangle.getWidth() as int));
        final int yCellPosition = jint(viewY + (maskPoint.getY() as int) + (maskRectangle.getHeight() as int));
        return geographicMapInterfaceArray[0]!.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    @override
    GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(covariant List<BasicGeographicMap?> geographicMapInterfaceArray, covariant List<GeographicMapCellType?> geographicMapCellTypeArray, covariant VelocityProperties velocityProperties, covariant AllBinaryLayer layer, int x, int y) {
        final BasicArrayList geographicMapCellPositionList = this.unsafeGeographicMapCellPositionList;
        this.get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y);
        final GeographicMapCellPosition geographicMapCellPosition = this.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer);
        if (identical(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        } else {
        }
        return geographicMapCellPosition;
    }
    

    @override
    GeographicMapCellPosition getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(covariant List<BasicGeographicMap?> geographicMapInterfaceArray, covariant List<GeographicMapCellType?> geographicMapCellTypeArray, covariant BasicArrayList geographicMapCellPositionList, covariant VelocityProperties velocityProperties, covariant AllBinaryLayer layer) {
        this.unsafePossibleGeographicMapCellPositionList.clear();
        if (geographicMapCellPositionList.size() > 0) {
            final int size = geographicMapCellPositionList.size();
            for (int index = 0; index < size; index++) {
                final GeographicMapCellPosition possibleStepGeographicMapCellPosition = jJavaCast<GeographicMapCellPosition>(geographicMapCellPositionList.get(index));
                final dynamic tiledLayer = geographicMapInterfaceArray[0]!.getAllBinaryTiledLayer();
                if (possibleStepGeographicMapCellPosition.getColumn() > 0 && possibleStepGeographicMapCellPosition.getRow() > 0 && possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns() && possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()) {
                    this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
                    final bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
                    final bool hasOffMap = this.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray);
                    if (hasSolidBlock || hasOffMap) {
                        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    } else {
                        this.unsafePossibleGeographicMapCellPositionList.add(possibleStepGeographicMapCellPosition);
                    }
                }
            }
            if (this.unsafePossibleGeographicMapCellPositionList.size() > 0) {
                return jJavaCast<GeographicMapCellPosition>(this.unsafePossibleGeographicMapCellPositionList.get(0));
            }
        } else {
        }
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    @override
    void moveAndLand(covariant List<BasicGeographicMap?> geographicMapInterfaceArray, covariant List<GeographicMapCellType?> geographicMapCellTypeArray, covariant GeographicMapCellPosition geographicMapCellPosition, covariant VelocityProperties velocityProperties, covariant AllBinaryLayer layer, int x, int y) {
        if (!identical(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            final TopViewCharacterInterface topViewCharacterInterface = (((layer as dynamic) as TopViewCharacterInterface));
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y);
        } else {
        }
    }
    

    @override
    bool move(covariant List<BasicGeographicMap?> geographicMapInterfaceArray, covariant List<GeographicMapCellType?> geographicMapCellTypeArray, covariant VelocityProperties velocityProperties, covariant AllBinaryLayer layer, int x, int y) {
        final GeographicMapCellPosition geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y);
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y);
        if (identical(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return false;
        } else {
            return true;
        }
    }
    

    @override
    void left(covariant List<BasicGeographicMap?> geographicMapInterfaceArray, covariant List<GeographicMapCellType?> geographicMapCellTypeArray, covariant VelocityProperties velocityProperties, covariant AllBinaryLayer layer) {
        final GeographicMapCellPosition geographicMapCellPosition = this.getLeftPosition(geographicMapInterfaceArray, layer);
        if (!identical(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            final GeographicMapCellPosition possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0]!.getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), jint(geographicMapCellPosition.getRow() - 1));
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            final bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            final TopViewCharacterInterface topViewCharacterInterface = (((layer as dynamic) as TopViewCharacterInterface));
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    topViewCharacterInterface.leftp();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0);
                }
            } else {
                topViewCharacterInterface.leftp();
            }
        }
    }
    

    @override
    void right(covariant List<BasicGeographicMap?> geographicMapInterfaceArray, covariant List<GeographicMapCellType?> geographicMapCellTypeArray, covariant VelocityProperties velocityProperties, covariant AllBinaryLayer layer) {
        final GeographicMapCellPosition geographicMapCellPosition = this.getRightPosition(geographicMapInterfaceArray, layer);
        if (!identical(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            final GeographicMapCellPosition possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0]!.getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), jint(geographicMapCellPosition.getRow() - 1));
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            final bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            final TopViewCharacterInterface topViewCharacterInterface = (((layer as dynamic) as TopViewCharacterInterface));
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    topViewCharacterInterface.rightp();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0);
                }
            } else {
                topViewCharacterInterface.rightp();
            }
        }
    }
}

