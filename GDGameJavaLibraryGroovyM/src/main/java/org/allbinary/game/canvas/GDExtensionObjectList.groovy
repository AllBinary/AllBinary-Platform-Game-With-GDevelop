/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.GDWorldImage;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.util.BasicArrayList;

/** Creation bindings for an object-list parameter, including when the live list is empty. */
@groovy.transform.CompileStatic
public final class GDExtensionObjectList {
    private final int layout;

    private final String name;

    private final GDObjectFactory objects;

    private final GDGameLayerFactory layers;

    private final int width;

    private final int height;

    private final float scale;

    @groovy.transform.PackageScope final BasicArrayList instances;

    private int sequence;

    public GDExtensionObjectList(final int layout, final String name, final GDObjectFactory objects, final GDGameLayerFactory layers, final BasicArrayList instances, final int width, final int height, final float scale) {
        this.@layout = layout;
        this.@name = name;
        this.@objects = objects;
        this.@layers = layers;
        this.@instances = instances;
        this.@width = width;
        this.@height = height;
        this.@scale = scale;
        this.@sequence = instances.size();
    }

    /** Use the factory dimensions directly. A newly generated board has no instances to measure. */
    @groovy.transform.PackageScope void createGrid(final GDInstructionState state, final int rows, final int columns, final double x, final double y, final double rowSpacing, final double columnSpacing, final String batch, final String layer, final int depth) throws Exception {
        final double stepX = this.width + columnSpacing;
        final double stepY = this.height + rowSpacing;
        int creation = 0;
        for (int row = 0; row < rows; row++) {
            for (int column = 0; column < columns; column++) {
                final GDGameLayer item = this.create(state, ((int) (x + column * stepX)), ((int) (y + row * stepY)), layer);
                state.@variables.set(item.@gdObject, 'RowID', row + 1);
                state.@variables.set(item.@gdObject, 'ColumnID', column + 1);
                state.@variables.set(item.@gdObject, 'CreationID', ++creation);
                state.@variables.set(item.@gdObject, 'BatchID', batch);
                if (depth != 0) {
                    item.@gdObject.@zOrder = item.@gdObject.@placementDepthBase + depth;
                    item.moveDXYZ(0, 0, item.@gdObject.@zOrder - item.getZP());
                    state.updateDepth(item);
                }
            }
        }
    }

    @groovy.transform.PackageScope void fill(final GDInstructionState state, final GDObject target, final double rowSpacing, final double columnSpacing, final String layer, final int depth) throws Exception {
        final double stepX = this.width + columnSpacing;
        final double stepY = this.height + rowSpacing;
        if (stepX <= 0 || stepY <= 0) {
            return;
        }
        final int columns = ((int) Math.floor(target.@width / stepX));
        final int rows = ((int) Math.floor(target.@height / stepY));
        for (int row = 0; row < rows; row++) {
            for (int column = 0; column < columns; column++) {
                final GDGameLayer item = this.create(state, target.X() + ((int) (column * stepX)), target.Y() + ((int) (row * stepY)), layer);
                item.@gdObject.@zOrder = item.@gdObject.@placementDepthBase + depth;
                item.moveDXYZ(0, 0, item.@gdObject.@zOrder - item.getZP());
                state.updateDepth(item);
            }
        }
    }

    public GDGameLayer create(final GDInstructionState state, final int x, final int y, final String layer) throws Exception {
        return this.createSized(state, x, y, layer, this.width, this.height, GDObject.NO_SHARED_FRAME);
    }

    @groovy.transform.PackageScope GDGameLayer createSized(final GDInstructionState state, final int x, final int y, final String layer, final int width, final int height, final GDWorldImage[] frame) throws Exception {
        final GDObject anyType = this.objects.get(width, height, this.name);
        anyType.@sharedFrame = frame;
        anyType.set('', x, y, state.creationDepth(layer));
        anyType.@gdLayerName = layer;
        anyType.@placementDepthBase = state.layerDepthOffset(layer);
        final GDGameLayer instance = this.layers.create(this.layout, this.name + '_extension_' + this.sequence++, anyType, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
        instance.setAllBinaryGameLayerManager(state.@layerManager);
        instance.updateGDObject(0);
        this.instances.add(instance);
        state.@layerManager.insert(instance);
        return instance;
    }

}


