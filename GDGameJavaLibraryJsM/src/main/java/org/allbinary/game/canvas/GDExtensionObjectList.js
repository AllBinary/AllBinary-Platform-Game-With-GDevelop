/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
//not GWT import const GDWorldImage
import { GDConditionWithGroupActions } from '../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.js';
//not GWT import const GDConditionWithGroupActions
import { GDObject } from '../../../../org/allbinary/game/layout/GDObject.js';
//not GWT import const GDObjectFactory
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//sameFolderImports - not GWT import - same folder const GDInstructionState
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
// Creation bindings for an object-list parameter, including when the live list is empty. 
export class GDExtensionObjectList extends Object {
    constructor(layout, name, objects, layers, instances, width, height, scale) {
        super();
        this.sequence = 0;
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
    //@Throws(Exception.constructor)
    createGrid(state, rows, columns, x, y, rowSpacing, columnSpacing, batch, layer, depth) {
        let stepX = this.width + columnSpacing;
        ;
        let stepY = this.height + rowSpacing;
        ;
        let creation = 0;
        ;
        for (let row = 0; row < rows; row++) {
            for (let column = 0; column < columns; column++) {
                let item = this.create(state, jr$d2i(x + column * stepX), jr$d2i(y + row * stepY), layer);
                ;
                state.variables.set(item.gdObject, "RowID", (row + 1 | 0));
                state.variables.set(item.gdObject, "ColumnID", (column + 1 | 0));
                state.variables.set(item.gdObject, "CreationID", (creation = creation + 1 | 0));
                state.variables.set(item.gdObject, "BatchID", batch);
                if (depth != 0) {
                    item.gdObject.zOrder = item.gdObject.placementDepthBase + depth | 0;
                    item.moveDXYZ(0, 0, (item.gdObject.zOrder - item.getZP() | 0));
                    state.updateDepth(item);
                }
            }
        }
    }
    //@Throws(Exception.constructor)
    fill(state, target, rowSpacing, columnSpacing, layer, depth) {
        let stepX = this.width + columnSpacing;
        ;
        let stepY = this.height + rowSpacing;
        ;
        if (stepX <= 0 || stepY <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let columns = jr$d2i(Math.floor(target.width / stepX));
        ;
        let rows = jr$d2i(Math.floor(target.height / stepY));
        ;
        for (let row = 0; row < rows; row++) {
            for (let column = 0; column < columns; column++) {
                let item = this.create(state, (target.X() + jr$d2i(column * stepX) | 0), (target.Y() + jr$d2i(row * stepY) | 0), layer);
                ;
                item.gdObject.zOrder = item.gdObject.placementDepthBase + depth | 0;
                item.moveDXYZ(0, 0, (item.gdObject.zOrder - item.getZP() | 0));
                state.updateDepth(item);
            }
        }
    }
    //@Throws(Exception.constructor)
    create(state, x, y, layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.createSized(state, x, y, layer, this.width, this.height, GDObject.NO_SHARED_FRAME);
        ;
    }
    //@Throws(Exception.constructor)
    createSized(state, x, y, layer, width, height, frame) {
        let anyType = this.objects.get(width, height, this.name);
        ;
        anyType.sharedFrame = frame;
        anyType.set$overload2("", x, y, state.creationDepth(layer));
        anyType.gdLayerName = layer;
        anyType.placementDepthBase = state.layerDepthOffset(layer);
        let instance = this.layers.create(this.layout, this.name + "_extension_" + ((this.sequence = this.sequence + 1 | 0) - 1 | 0), anyType, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
        ;
        instance.setAllBinaryGameLayerManager(state.layerManager);
        instance.updateGDObject(0);
        this.instances.add(instance);
        state.layerManager.insert(instance);
        //if statement needs to be on the same line and ternary does not work the same way.
        return instance;
    }
}
