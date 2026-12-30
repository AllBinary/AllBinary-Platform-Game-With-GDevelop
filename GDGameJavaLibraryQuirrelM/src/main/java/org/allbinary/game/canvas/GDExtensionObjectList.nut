// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Creation bindings for an object-list parameter, including when the live list is empty. 
::GDExtensionObjectList <- class(::JObject) {
    static jclassname = "GDExtensionObjectList";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    layout = 0;
    name = null;
    objects = null;
    layers = null;
    width = 0;
    height = 0;
    scale = 0.0;
    instances = null;
    sequence = 0;

    function initFields_GDExtensionObjectList() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_GDExtensionObjectList_8(layout, name, objects, layers, instances, width, height, scale) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDExtensionObjectList();
        this.layout = layout;
        this.name = name;
        this.objects = objects;
        this.layers = layers;
        this.instances = instances;
        this.width = width;
        this.height = height;
        this.scale = scale;
        this.sequence = instances.size_0();
        return this;
    }
    

    function createGrid_10(state, rows, columns, x, y, rowSpacing, columnSpacing, batch, layer, depth) {
        local stepX = ((this.width).tofloat() + columnSpacing);
        local stepY = ((this.height).tofloat() + rowSpacing);
        local creation = 0;
        for (local row = 0; (row < rows); row++) {
            for (local column = 0; (column < columns); column++) {
                local item = this.create_4(state, ::jd2i(((x + ((column).tofloat() * stepX)))), ::jd2i(((y + ((row).tofloat() * stepY)))), layer);
                state.variables.set_3(item.gdObject, "RowID", ::jint(row + 1));
                state.variables.set_3(item.gdObject, "ColumnID", ::jint(column + 1));
                state.variables.set_3(item.gdObject, "CreationID", (++creation == 2147483648 ? (creation -= 4294967296) : creation));
                state.variables.set_3(item.gdObject, "BatchID", batch);
                if ((depth != 0)) {
                    item.gdObject.zOrder = ::jint(item.gdObject.placementDepthBase + depth);
                    item.moveDXYZ_3(0, 0, ::jint(item.gdObject.zOrder - item.getZP_0()));
                    state.updateDepth_1(item);
                }
            }
        }
    }
    

    function fill_6(state, target, rowSpacing, columnSpacing, layer, depth) {
        local stepX = ((this.width).tofloat() + columnSpacing);
        local stepY = ((this.height).tofloat() + rowSpacing);
        if (((stepX <= 0.0) || (stepY <= 0.0))) {
            return;
        }
        local columns = ::jd2i(::Math.floor_1((stepX != 0 ? ((target.width).tofloat()).tofloat() / stepX : ::jfdiv(((target.width).tofloat()).tofloat(), stepX))));
        local rows = ::jd2i(::Math.floor_1((stepY != 0 ? ((target.height).tofloat()).tofloat() / stepY : ::jfdiv(((target.height).tofloat()).tofloat(), stepY))));
        for (local row = 0; (row < rows); row++) {
            for (local column = 0; (column < columns); column++) {
                local item = this.create_4(state, ::jint(target.X_0() + ::jd2i((((column).tofloat() * stepX)))), ::jint(target.Y_0() + ::jd2i((((row).tofloat() * stepY)))), layer);
                item.gdObject.zOrder = ::jint(item.gdObject.placementDepthBase + depth);
                item.moveDXYZ_3(0, 0, ::jint(item.gdObject.zOrder - item.getZP_0()));
                state.updateDepth_1(item);
            }
        }
    }
    

    function create_4(state, x, y, layer) {
        return this.createSized_7(state, x, y, layer, this.width, this.height, ::GDObject.staticGet_NO_SHARED_FRAME());
    }
    

    function createSized_7(state, x, y, layer, width, height, frame) {
        local anyType = this.objects.get_3(width, height, this.name);
        anyType.sharedFrame = frame;
        anyType.set_4("", x, y, state.creationDepth_1(layer));
        anyType.gdLayerName = layer;
        anyType.placementDepthBase = state.layerDepthOffset_1(layer);
        local instance = this.layers.create_6(this.layout, ((this.name + "_extension_") + ::jstr((this.sequence++ == 2147483647 ? (this.sequence -= 4294967296) + 4294967295 : this.sequence - 1))), anyType, this.scale, this.scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
        instance.setAllBinaryGameLayerManager_1(state.layerManager);
        instance.updateGDObject_1(0);
        this.instances.add_1(instance);
        state.layerManager.insert_1(instance);
        return instance;
    }
}


