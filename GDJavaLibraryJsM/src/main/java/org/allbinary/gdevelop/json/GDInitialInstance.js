/*
        *
        *  GDevelop to AllBinary Core
        *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.
*/
var _a, _b;
var _c;
/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
//import { Double } from '../../../../java/lang/Double.js';
const Double = ((_c = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.Double) !== null && _c !== void 0 ? _c : class {
});
//not plain js import { ABHashMap } 
const ABHashMap = globalThis.org.allbinary.util.ABHashMap;
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//not plain js import { BasicArrayListD } 
const BasicArrayListD = globalThis.org.allbinary.util.BasicArrayListD;
//not GWT import const JSONObject
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDProjectStrings } from './GDProjectStrings.js';
//sameFolderImports - not GWT import - same folder const GDProjectStrings
import { GDVariable } from './GDVariable.js';
//sameFolderImports - not GWT import - same folder const GDVariable
export class GDInitialInstance extends Object {
    constructor(jsonObject) {
        super();
        this.numberPropertiesMap = new ABHashMap();
        this.stringPropertiesMap = new ABHashMap();
        this.initialVariableList = new BasicArrayListD();
        let gdProjectStrings = GDProjectStrings.getInstance();
        ;
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.x = jsonObject.getDouble(gdProjectStrings.X);
        this.y = jsonObject.getDouble(gdProjectStrings.Y);
        this.angle = jsonObject.getDouble(gdProjectStrings.ANGLE);
        this.zOrder = jsonObject.getInt(gdProjectStrings.Z_ORDER);
        this.personalizedSize = jsonObject.getBoolean(gdProjectStrings.CUSTOM_SIZE);
        this.layer = jsonObject.getString(gdProjectStrings.LAYER);
        this.width = (this.personalizedSize || jsonObject.has(gdProjectStrings.WIDTH) ? jsonObject.getDouble(gdProjectStrings.WIDTH) : 0);
        this.height = (this.personalizedSize || jsonObject.has(gdProjectStrings.HEIGHT) ? jsonObject.getDouble(gdProjectStrings.HEIGHT) : 0);
        this.persistentUuid = (jsonObject.has(gdProjectStrings.PERSISTED_UUID) ? jsonObject.getString(gdProjectStrings.PERSISTED_UUID) : "");
        let numberPropertiesJSONArray = jsonObject.getJSONArray(gdProjectStrings.NUMBER_PROPERTIES);
        ;
        let size = numberPropertiesJSONArray.length();
        ;
        let nextJSONObject;
        ;
        let name;
        ;
        let valueAsDouble;
        ;
        for (let index = 0; index < size; index++) {
            nextJSONObject = numberPropertiesJSONArray.getJSONObject(index);
            name = nextJSONObject.getString(gdProjectStrings.NAME);
            valueAsDouble = nextJSONObject.getDouble(gdProjectStrings.VALUE);
            this.numberPropertiesMap.put(name, valueAsDouble);
        }
        let stringPropertiesJSONArray = jsonObject.getJSONArray(gdProjectStrings.STRING_PROPERTIES);
        ;
        size = stringPropertiesJSONArray.length();
        let value;
        ;
        for (let index = 0; index < size; index++) {
            nextJSONObject = stringPropertiesJSONArray.getJSONObject(index);
            name = nextJSONObject.getString(gdProjectStrings.NAME);
            value = nextJSONObject.getString(gdProjectStrings.VALUE);
            this.stringPropertiesMap.put(name, value);
        }
        let variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.INITIAL_VARIABLE);
        ;
        size = variableJSONArray.length();
        for (let index = 0; index < size; index++) {
            this.initialVariableList.add(new GDVariable(variableJSONArray.getJSONObject(index)));
        }
    }
}
