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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/GameInfo.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapEventHandler.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';

class GDGameLayerManager extends AllBinaryGameLayerManager implements GeographicMapCompositeInterface {
    static int MAX_LEVEL = 7;
    late List<BasicGeographicMap?> geographicMapInterfaceArray;
    late List<GeographicMapCellType?> geographicMapCellTypeArray_jfield;
    int layout = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDGameLayerManager() {
    this.geographicMapInterfaceArray = BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;
    this.geographicMapCellTypeArray_jfield = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
    this.layout = 0;
    }
    

    GDGameLayerManager(BasicColor backgroundBasicColor, BasicColor foregroundBasicColor, GameInfo gameInfo) : super(backgroundBasicColor, foregroundBasicColor, gameInfo) {
        this.initFieldsGDGameLayerManager();
        
    }
    

    @override
    void remove(dynamic layerInterface) {
        if (layerInterface == null) {
            this.logUtil.putF("Remove: null", this, "remove");
            return;
        }
        super.remove(layerInterface);
    }
    

    @override
    List<BasicGeographicMap?> getGeographicMapInterface() {
        return this.geographicMapInterfaceArray;
    }
    

    @override
    void setGeographicMapInterface(covariant List<BasicGeographicMap?> geographicMapInterfaceArray) {
        final CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(jfieldstr(() => commonStrings.START) + jstr(this), this, commonStrings.PROCESS);
        this.geographicMapInterfaceArray = geographicMapInterfaceArray;
        this.geographicMapCellTypeArray_jfield = List<GeographicMapCellType?>.filled(this.geographicMapInterfaceArray.length, null);
        final GeographicMapEventHandler geographicMapEventHandler = GeographicMapEventHandler.getInstance();
        geographicMapEventHandler.fireEvent();
        geographicMapEventHandler.removeAllListeners();
    }
    

    @override
    List<GeographicMapCellType?> geographicMapCellTypeArray() {
        return this.geographicMapCellTypeArray_jfield;
    }
}

