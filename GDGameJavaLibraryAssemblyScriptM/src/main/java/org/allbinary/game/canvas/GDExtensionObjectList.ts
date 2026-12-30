// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDGameLayerFactory
// import org.allbinary.game.layer.GDWorldImage
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.GDObjectFactory
// import org.allbinary.util.BasicArrayList

// Creation bindings for an object-list parameter, including when the live list is empty. 
@global export class GDExtensionObjectList extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDExtensionObjectList";
    }
    layout: i32 = 0;
    name: string | null = null;
    objects: GDObjectFactory | null = null;
    layers: GDGameLayerFactory | null = null;
    width: i32 = 0;
    height: i32 = 0;
    scale: f32 = 0.0;
    instances: BasicArrayList | null = null;
    sequence: i32 = 0;

    jfields_GDExtensionObjectList(): void {
    
    
    
    
    
    
    
    
    
    }
    

    jinit_GDExtensionObjectList_8(layout: i32, name: string | null, objects: GDObjectFactory | null, layers: GDGameLayerFactory | null, instances: BasicArrayList | null, width: i32, height: i32, scale: f32): GDExtensionObjectList {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDExtensionObjectList();
        this.layout = layout;
        this.name = name;
        this.objects = objects;
        this.layers = layers;
        this.instances = instances;
        this.width = width;
        this.height = height;
        this.scale = scale;
        { const jt = instances!.size(); if (JThrowable.pending !== null) return this; this.sequence = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
    

    createGrid(state: GDInstructionState | null, rows: i32, columns: i32, x: f64, y: f64, rowSpacing: f64, columnSpacing: f64, batch: string | null, layer: string | null, depth: i32): void {
        if (JThrowable.pending !== null) return;
        let stepX: f64 = (<f64>(this.width)) + columnSpacing;
        let stepY: f64 = (<f64>(this.height)) + rowSpacing;
        let creation: i32 = 0;
        for (let row: i32 = 0; row < rows; row++) {
            for (let column: i32 = 0; column < columns; column++) {
                let item: GDGameLayer | null = this.create(state, JMath.toInt((x + (<f64>(column)) * stepX)), JMath.toInt((y + (<f64>(row)) * stepY)), layer); if (JThrowable.pending !== null) return;
                state!.variables!.set(item!.gdObject, "RowID", jbox(row + 1)); if (JThrowable.pending !== null) return;
                state!.variables!.set(item!.gdObject, "ColumnID", jbox(column + 1)); if (JThrowable.pending !== null) return;
                state!.variables!.set(item!.gdObject, "CreationID", jbox(++creation)); if (JThrowable.pending !== null) return;
                state!.variables!.set(item!.gdObject, "BatchID", batch); if (JThrowable.pending !== null) return;
                if (depth != 0) {
                    item!.gdObject!.zOrder = item!.gdObject!.placementDepthBase + depth;
                    item!.moveDXYZ(0, 0, item!.gdObject!.zOrder - item!.getZP()); if (JThrowable.pending !== null) return;
                    state!.updateDepth(item); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    fill(state: GDInstructionState | null, target: GDObject | null, rowSpacing: f64, columnSpacing: f64, layer: string | null, depth: i32): void {
        if (JThrowable.pending !== null) return;
        let stepX: f64 = (<f64>(this.width)) + columnSpacing;
        let stepY: f64 = (<f64>(this.height)) + rowSpacing;
        if (stepX <= 0.0 || stepY <= 0.0) {
            return;
        }
        let columns: i32 = JMath.toInt(JMath.floor((<f64>(target!.width)) / stepX)); if (JThrowable.pending !== null) return;
        let rows: i32 = JMath.toInt(JMath.floor((<f64>(target!.height)) / stepY)); if (JThrowable.pending !== null) return;
        for (let row: i32 = 0; row < rows; row++) {
            for (let column: i32 = 0; column < columns; column++) {
                let item: GDGameLayer | null = this.create(state, target!.X() + JMath.toInt(((<f64>(column)) * stepX)), target!.Y() + JMath.toInt(((<f64>(row)) * stepY)), layer); if (JThrowable.pending !== null) return;
                item!.gdObject!.zOrder = item!.gdObject!.placementDepthBase + depth;
                item!.moveDXYZ(0, 0, item!.gdObject!.zOrder - item!.getZP()); if (JThrowable.pending !== null) return;
                state!.updateDepth(item); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    create(state: GDInstructionState | null, x: i32, y: i32, layer: string | null): GDGameLayer | null {
        if (JThrowable.pending !== null) return null;
        return this.createSized(state, x, y, layer, this.width, this.height, GDObject.NO_SHARED_FRAME);
    }
    

    createSized(state: GDInstructionState | null, x: i32, y: i32, layer: string | null, width: i32, height: i32, frame: StaticArray<GDWorldImage | null> | null): GDGameLayer | null {
        if (JThrowable.pending !== null) return null;
        let anyType: GDObject | null = this.objects!.get(width, height, this.name); if (JThrowable.pending !== null) return null;
        anyType!.sharedFrame = frame;
        anyType!.set_4_Stringintintint("", x, y, state!.creationDepth(layer)); if (JThrowable.pending !== null) return null;
        anyType!.gdLayerName = layer;
        { const jo = anyType; const jt = state!.layerDepthOffset(layer); if (JThrowable.pending !== null) return null; jo!.placementDepthBase = jt; }; if (JThrowable.pending !== null) return null;
        let instance: GDGameLayer | null = this.layers!.create(this.layout, jstr(jstr(this.name) + jstr("_extension_")) + jstr(this.sequence++), anyType, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); if (JThrowable.pending !== null) return null;
        instance!.setAllBinaryGameLayerManager(state!.layerManager); if (JThrowable.pending !== null) return null;
        instance!.updateGDObject(0); if (JThrowable.pending !== null) return null;
        this.instances!.add(instance); if (JThrowable.pending !== null) return null;
        state!.layerManager!.insert(instance); if (JThrowable.pending !== null) return null;
        return instance;
    }
}

