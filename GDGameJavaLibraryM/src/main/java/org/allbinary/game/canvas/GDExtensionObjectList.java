package org.allbinary.game.canvas;

import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.util.BasicArrayList;

/** Creation bindings for an object-list parameter, including when the live list is empty. */
public final class GDExtensionObjectList {
    private final int layout;
    private final String name;
    private final GDObjectFactory objects;
    private final GDGameLayerFactory layers;
    private final int width;
    private final int height;
    private final float scale;
    final BasicArrayList instances;
    private int sequence;

    public GDExtensionObjectList(final int layout, final String name, final GDObjectFactory objects,
            final GDGameLayerFactory layers, final BasicArrayList instances,
            final int width, final int height, final float scale) {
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

    GDGameLayer create(final GDInstructionState state, final int x, final int y, final String layer) throws Exception {
        final GDObject object = this.objects.get(this.width, this.height, this.name);
        object.set("", x, y, 0);
        object.gdLayerName = layer;
        final GDGameLayer instance = this.layers.create(this.layout, this.name + "_extension_" + this.sequence++,
                object, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
        instance.setAllBinaryGameLayerManager(state.layerManager);
        instance.updateGDObject(0);
        this.instances.add(instance);
        state.layerManager.insert(instance);
        return instance;
    }
}
