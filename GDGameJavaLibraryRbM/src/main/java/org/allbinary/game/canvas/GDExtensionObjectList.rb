# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Creation bindings for an object-list parameter, including when the live list is empty. 
class GDExtensionObjectList
    attr_accessor :layout, :name, :objects, :layers, :width, :height, :scale, :instances, :sequence

    def jfields_org_allbinary_game_canvas_GDExtensionObjectList
        @layout = 0 unless instance_variable_defined?(:@layout)
        @name = nil unless instance_variable_defined?(:@name)
        @objects = nil unless instance_variable_defined?(:@objects)
        @layers = nil unless instance_variable_defined?(:@layers)
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @scale = 0.0 unless instance_variable_defined?(:@scale)
        @instances = nil unless instance_variable_defined?(:@instances)
        @sequence = 0 unless instance_variable_defined?(:@sequence)
    end
    

    def initialize(layout, name, objects, layers, instances, width, height, scale)
        scale = scale.to_f
        jfields_org_allbinary_game_canvas_GDExtensionObjectList
        @layout = layout
        @name = name
        @objects = objects
        @layers = layers
        @instances = instances
        @width = width
        @height = height
        @scale = scale
        @sequence = instances.size()
    end
    

    # throws Exception
    def createGrid(state, rows, columns, x, y, rowSpacing, columnSpacing, batch, layer, depth)
        x = x.to_f
        y = y.to_f
        rowSpacing = rowSpacing.to_f
        columnSpacing = columnSpacing.to_f
        stepX = (@width).to_f + columnSpacing
        stepY = (@height).to_f + rowSpacing
        creation = 0
        row = 0
        while row < rows
            column = 0
            while column < columns
                item = self.create(state, ((x + (column).to_f * stepX)).java_d2i, ((y + (row).to_f * stepY)).java_d2i, layer)
                state.variables.set(item.gdObject, "RowID", ((((row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                state.variables.set(item.gdObject, "ColumnID", ((((column + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                state.variables.set(item.gdObject, "CreationID", (creation = ((((creation + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                state.variables.set(item.gdObject, "BatchID", batch)
                if depth != 0
                    item.gdObject.zOrder = item.gdObject.placementDepthBase + depth
                    item.moveDXYZ(0, 0, item.gdObject.zOrder - item.getZP())
                    state.updateDepth(item)
                end
                column += 1
            end
            row += 1
        end
    end
    

    # throws Exception
    def fill(state, target, rowSpacing, columnSpacing, layer, depth)
        rowSpacing = rowSpacing.to_f
        columnSpacing = columnSpacing.to_f
        stepX = (@width).to_f + columnSpacing
        stepY = (@height).to_f + rowSpacing
        if stepX <= 0.0 || stepY <= 0.0
            return
        end
        columns = ((target.width / stepX).floor).java_d2i
        rows = ((target.height / stepY).floor).java_d2i
        row = 0
        while row < rows
            column = 0
            while column < columns
                item = self.create(state, target.X() + (((column).to_f * stepX)).java_d2i, target.Y() + (((row).to_f * stepY)).java_d2i, layer)
                item.gdObject.zOrder = item.gdObject.placementDepthBase + depth
                item.moveDXYZ(0, 0, item.gdObject.zOrder - item.getZP())
                state.updateDepth(item)
                column += 1
            end
            row += 1
        end
    end
    

    # throws Exception
    def create(state, x, y, layer)
        return self.createSized(state, x, y, layer, @width, @height, ::Org::Allbinary::Game::Layout::GDObject::NO_SHARED_FRAME)
    end
    

    # throws Exception
    def createSized(state, x, y, layer, width, height, frame)
        anyType = @objects.get(width, height, @name)
        anyType.sharedFrame = frame
        anyType.set("", x, y, state.creationDepth(layer))
        anyType.gdLayerName = layer
        anyType.placementDepthBase = state.layerDepthOffset(layer)
        instance = @layers.create(@layout, (@name).java_text + "_extension_" + ((jp = @sequence; @sequence = ((((@sequence + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)).to_s, anyType, @scale, @scale, ::Org::Allbinary::Game::Layer::Special::GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
        instance.setAllBinaryGameLayerManager(state.layerManager)
        instance.updateGDObject(0)
        @instances.add(instance)
        state.layerManager.insert(instance)
        return instance
    end
end

module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerFactory, "org/allbinary/game/layer/GDGameLayerFactory" unless const_defined?(:GDGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectFactory, "org/allbinary/game/layout/GDObjectFactory" unless const_defined?(:GDObjectFactory, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)

end; end; end; end

