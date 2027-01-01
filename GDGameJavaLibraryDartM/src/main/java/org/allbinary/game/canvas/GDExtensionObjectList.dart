// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayerFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';
import 'package:allbinary/org/allbinary/game/layer/special/GDConditionWithGroupActions.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObjectFactory.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';

// Creation bindings for an object-list parameter, including when the live list is empty. 
class GDExtensionObjectList {
    int layout = 0;
    dynamic name;
    dynamic objects;
    late GDGameLayerFactory layers;
    int width = 0;
    int height = 0;
    double scale = 0.0;
    late BasicArrayList instances;
    int sequence = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDExtensionObjectList() {
    
    
    
    
    
    
    
    
    
    }
    

    GDExtensionObjectList(int layout, String name, GDObjectFactory objects, GDGameLayerFactory layers, BasicArrayList instances, int width, int height, double scale) {
        this.initFieldsGDExtensionObjectList();
        this.layout = layout;
        this.name = name;
        this.objects = objects;
        this.layers = layers;
        this.instances = instances;
        this.width = width;
        this.height = height;
        this.scale = scale;
        this.sequence = instances.size();
    }
    

    void createGrid(GDInstructionState state, int rows, int columns, double x, double y, double rowSpacing, double columnSpacing, dynamic batch, dynamic layer, int depth) {
        final double stepX = (this.width).toDouble() + columnSpacing;
        final double stepY = (this.height).toDouble() + rowSpacing;
        int creation = 0;
        for (int row = 0; row < rows; row++) {
            for (int column = 0; column < columns; column++) {
                final GDGameLayer item = this.create(state, JMath.toInt32((x + (column).toDouble() * stepX)), JMath.toInt32((y + (row).toDouble() * stepY)), layer);
                state.variables.set(item.gdObject, "RowID", row + 1);
                state.variables.set(item.gdObject, "ColumnID", column + 1);
                state.variables.set(item.gdObject, "CreationID", (creation = jint(creation + 1)));
                state.variables.set(item.gdObject, "BatchID", batch);
                if (depth != 0) {
                    item.gdObject.zOrder = jint(item.gdObject.placementDepthBase + depth);
                    item.moveDXYZ(0, 0, jint(item.gdObject.zOrder - (item.getZP() as int)));
                    state.updateDepth(item);
                }
            }
        }
    }
    

    void fill(GDInstructionState state, GDObject target, double rowSpacing, double columnSpacing, dynamic layer, int depth) {
        final double stepX = (this.width).toDouble() + columnSpacing;
        final double stepY = (this.height).toDouble() + rowSpacing;
        if (stepX <= 0.0 || stepY <= 0.0) {
            return;
        }
        final int columns = JMath.toInt32(JMath.floor((target.width).toDouble() / stepX));
        final int rows = JMath.toInt32(JMath.floor((target.height).toDouble() / stepY));
        for (int row = 0; row < rows; row++) {
            for (int column = 0; column < columns; column++) {
                final GDGameLayer item = this.create(state, jint(target.X() + JMath.toInt32(((column).toDouble() * stepX))), jint(target.Y() + JMath.toInt32(((row).toDouble() * stepY))), layer);
                item.gdObject.zOrder = jint(item.gdObject.placementDepthBase + depth);
                item.moveDXYZ(0, 0, jint(item.gdObject.zOrder - (item.getZP() as int)));
                state.updateDepth(item);
            }
        }
    }
    

    GDGameLayer create(GDInstructionState state, int x, int y, dynamic layer) {
        return this.createSized(state, x, y, layer, this.width, this.height, GDObject.NO_SHARED_FRAME);
    }
    

    GDGameLayer createSized(GDInstructionState state, int x, int y, dynamic layer, int width, int height, List<GDWorldImage?> frame) {
        final GDObject anyType = this.objects.get(width, height, this.name);
        anyType.sharedFrame = frame;
        anyType.set("", x, y, state.creationDepth(layer));
        anyType.gdLayerName = layer;
        anyType.placementDepthBase = state.layerDepthOffset(layer);
        final GDGameLayer instance = this.layers.create(this.layout, jstr(this.name) + "_extension_" + jstr(jold(this.sequence, this.sequence = jint(this.sequence + 1))), anyType, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
        instance.setAllBinaryGameLayerManager(state.layerManager);
        instance.updateGDObject(0);
        this.instances.add(instance);
        state.layerManager.insert(instance);
        return instance;
    }
}

