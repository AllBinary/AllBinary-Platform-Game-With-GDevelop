// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Creation bindings for an object-list parameter, including when the live list is empty. 
class GDExtensionObjectList is JObject {
  javaClassName { "org.allbinary.game.canvas.GDExtensionObjectList" }

  layout { _layout }
  layout=(value) { _layout = value }
  name { _name }
  name=(value) { _name = value }
  objects { _objects }
  objects=(value) { _objects = value }
  layers { _layers }
  layers=(value) { _layers = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  scale { _scale }
  scale=(value) { _scale = value }
  instances { _instances }
  instances=(value) { _instances = value }
  sequence { _sequence }
  sequence=(value) { _sequence = value }

  initZeroes_GDExtensionObjectList() {
    _layout = 0
    _name = null
    _objects = null
    _layers = null
    _width = 0
    _height = 0
    _scale = 0.0
    _instances = null
    _sequence = 0
  }
  initFields_GDExtensionObjectList() {
        
        
        
        
        
        
        
        
        
  }
    
    construct new(layout, name, objects, layers, instances, width, height, scale) {
    initZeroes_GDExtensionObjectList()
        super()
        initFields_GDExtensionObjectList()
        _layout = layout
        _name = name
        _objects = objects
        _layers = layers
        _instances = instances
        _width = width
        _height = height
        _scale = scale
        _sequence = instances.size()
    }
    

    createGrid(state, rows, columns, x, y, rowSpacing, columnSpacing, batch, layer, depth) {
        var stepX = (_width + columnSpacing)
        var stepY = (_height + rowSpacing)
        var creation = 0
        if (true) {
            var row = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    row = JR.i32(row + 1)
                }
                jfirst = false
                if (!((row < rows))) break
            if (true) {
                var column = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        column = JR.i32(column + 1)
                    }
                    jfirst = false
                    if (!((column < columns))) break
                var item = this.create(state, JR.d2i(((x + (column * stepX)))), JR.d2i(((y + (row * stepY)))), layer)
                state.variables.set(item.gdObject, "RowID", JR.i32(row + 1))
                state.variables.set(item.gdObject, "ColumnID", JR.i32(column + 1))
                state.variables.set(item.gdObject, "CreationID", Fn.new {
creation = JR.i32(creation + 1)
return creation
}.call())
                state.variables.set(item.gdObject, "BatchID", batch)
                if ((depth != 0)) {
                    item.gdObject.zOrder = JR.i32(item.gdObject.placementDepthBase + depth)
                    item.moveDXYZ(0, 0, JR.i32(item.gdObject.zOrder - item.getZP()))
                    state.updateDepth(item)
                }
                }
            }
            }
        }
    }
    

    fill(state, target, rowSpacing, columnSpacing, layer, depth) {
        var stepX = (_width + columnSpacing)
        var stepY = (_height + rowSpacing)
        if (((stepX <= 0) || (stepY <= 0))) {
            return
        }
        var columns = JR.d2i(((target.width / stepX)).floor)
        var rows = JR.d2i(((target.height / stepY)).floor)
        if (true) {
            var row = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    row = JR.i32(row + 1)
                }
                jfirst = false
                if (!((row < rows))) break
            if (true) {
                var column = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        column = JR.i32(column + 1)
                    }
                    jfirst = false
                    if (!((column < columns))) break
                var item = this.create(state, JR.i32(target.X() + JR.d2i(((column * stepX)))), JR.i32(target.Y() + JR.d2i(((row * stepY)))), layer)
                item.gdObject.zOrder = JR.i32(item.gdObject.placementDepthBase + depth)
                item.moveDXYZ(0, 0, JR.i32(item.gdObject.zOrder - item.getZP()))
                state.updateDepth(item)
                }
            }
            }
        }
    }
    

    create(state, x, y, layer) {
        return this.createSized(state, x, y, layer, _width, _height, GDObject.NO_SHARED_FRAME)
    }
    

    createSized(state, x, y, layer, width, height, frame) {
        var anyType = _objects.get(width, height, _name)
        anyType.sharedFrame = frame
        anyType.set("", x, y, state.creationDepth(layer))
        anyType.gdLayerName = layer
        anyType.placementDepthBase = state.layerDepthOffset(layer)
        var instance = _layers.create(_layout, JR.str(JR.str(_name) + "_extension_") + JR.str(Fn.new {
var jold = _sequence
_sequence = JR.i32(jold + 1)
return jold
}.call()), anyType, _scale, _scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
        instance.setAllBinaryGameLayerManager(state.layerManager)
        instance.updateGDObject(0)
        _instances.add(instance)
        state.layerManager.insert(instance)
        return instance
    }
}

import "../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions" for GDConditionWithGroupActions
import "../../../../org/allbinary/game/layout/GDObject" for GDObject

