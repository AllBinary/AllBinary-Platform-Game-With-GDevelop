/* Generated Code Do Not Modify */
var _a, _b;
var _c;
import { Object } from '../../../../java/lang/Object.js';
//import { Class } from '../../../../java/lang/Class.js';
const Class = ((_c = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.Class) !== null && _c !== void 0 ? _c : class {
});
import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
import { System } from '../../../../java/lang/System.js';
import { Math } from '../../../../java/lang/Math.js';
import { Integer } from '../../../../java/lang/Integer.js';
import { Array } from '../../../../java/lang/reflect/Array.js';
//not GWT import const Field
import { Modifier } from '../../../../java/lang/reflect/Modifier.js';
//not GWT import const Modifier
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList
import { Arrays } from '../../../../java/util/Arrays.js';
//not GWT import const Arrays
import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap
import { Map } from '../../../../java/util/Map.js';
//not GWT import const Map
import { WeakHashMap } from '../../../../java/util/WeakHashMap.js';
//not GWT import const WeakHashMap
import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//sameFolderImports - not GWT import - same folder const GDVariableNames
import { GDVariableNameUtil } from './GDVariableNameUtil.js';
//sameFolderImports - not GWT import - same folder const GDVariableNameUtil
import { GDSceneGlobals } from './GDSceneGlobals.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
function jr$class(a) { if (a === null || a === undefined)
    jr$null(); const kind = (b) => { if (!globalThis.Array.isArray(b))
    return typeof b === 'bigint' ? 'number' : typeof b; const first = b.find((c) => c !== null && c !== undefined); return (first === undefined ? 'object' : kind(first)) + '[]'; }; const b = kind(a); return jr$type(b === 'object' || b === 'function' ? a.constructor : b); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
const jr$fround = globalThis.Math.fround;
function jr$has(a, ...names) { return a !== null && typeof a === 'object' && names.every((name) => typeof a[name] === 'function'); }
function jr$nfe(a) { const e = new Error(a === null || a === undefined ? 'Cannot parse null string' : a === '' ? 'empty String' : 'For input string: "' + a + '"'); e.name = 'java.lang.NumberFormatException'; throw e; }
function jr$null() { throw new TypeError('null'); }
function jr$num(a) { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.doubleValue ? a.doubleValue() : a.longValue ? a.longValue() : a.valueOf(); }
function jr$pd(a) { if (a === null || a === undefined)
    jr$null(); const m = /^([+-]?(?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?)[fFdD]?$/.exec(a.trim()); if (m)
    return Number(m[1]); const b = a.trim(); return /^[+-]?NaN$/.test(b) ? NaN : /^[+-]?Infinity$/.test(b) ? Number(b) : jr$nfe(b); }
function jr$type(a) { var _a; var _b; const types = (_a = (_b = globalThis).jr$types) !== null && _a !== void 0 ? _a : (_b.jr$types = new globalThis.Map()); let b = types.get(a); if (!b) {
    const c = typeof a === 'string';
    const d = c ? a : a.name;
    const e = c && a.endsWith('[]');
    const f = (name) => { const g = new Error(name); g.name = 'java.lang.ReflectiveOperationException'; throw g; };
    b = { zero: /^(number|int|long|float|double|short|byte)$/.test(d) ? 0 : d === 'boolean' ? false : null, getName: () => d, getSimpleName: () => d, toString: () => d, isArray: () => e, getComponentType: () => e ? jr$type(a.slice(0, -2)) : null, getFields: () => [], getDeclaredFields: () => [], getField: f, getMethod: f, isAssignableFrom: (other) => other === b };
    types.set(a, b);
} return b; }
export class GDInstructionVariables extends Object {
    constructor() {
        super(...arguments);
        this.dynamic = new WeakHashMap();
        this.fields = new HashMap();
        this.removed = {};
    }
    static convert(type, value) {
        if (type == jr$type('string')) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return value.toString();
            ;
        }
        if (((value) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value)) {
            let number = value;
            ;
            if (type == jr$type('int')) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return jr$d2i(jr$num(number));
            }
            if (type == jr$type('long')) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return jr$num(number);
            }
            if (type == jr$type('float')) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return jr$fround(jr$num(number));
            }
            if (type == jr$type('double')) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return jr$num(number);
            }
            if (type == jr$type('short')) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return (jr$d2i(jr$num(number)) << 16 >> 16);
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    reset() {
        this.dynamic.clear();
    }
    field(owner, key) {
        let type = jr$class(owner);
        ;
        if (!this.fields.containsKey(type)) {
            let names = new HashMap();
            ;
            for (const field of type.getFields()) {
                if (!Modifier.isStatic(field.getModifiers())) {
                    let previous = names.get(field.getName());
                    ;
                    if (previous ==
                        null
                        || previous.getDeclaringClass().isAssignableFrom(field.getDeclaringClass())) {
                        names.put(field.getName(), field);
                    }
                }
            }
            this.fields.put(type, names);
        }
        if (!(key.length === 0) && /\p{Nd}/u.test(key[0])) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.fields.get(type).get("_" + key);
            ;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.fields.get(type).get(key);
        ;
    }
    //@Throws(Exception.constructor)
    get(owner, path) {
        if (owner ==
            null
            || owner == this.removed) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.removed;
        }
        let dot = path.indexOf('.');
        ;
        if (dot > 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.get(this.get(owner, path.substring(0, dot)), path.substring((dot + 1 | 0)));
            ;
        }
        if (globalThis.Array.isArray(owner) && !(path.length === 0) && /\p{Nd}/u.test(path[0])) {
            let index = Integer.parseInt(path);
            ;
            if (index >= 0 && index < Array.getLength(owner)) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return Array.get(owner, index);
                ;
            }
        }
        if ((owner instanceof ArrayList || owner instanceof BasicArrayList) && !(path.length === 0) && /\p{Nd}/u.test(path[0])) {
            let index = Integer.parseInt(path);
            ;
            if (owner instanceof ArrayList) {
                let list = owner;
                ;
                //if statement needs to be on the same line and ternary does not work the same way.
                return (index < list.size() ? list.get(index) : this.removed);
            }
            let list = owner;
            ;
            //if statement needs to be on the same line and ternary does not work the same way.
            return (index < list.size() ? list.get(index) : this.removed);
        }
        if (owner instanceof Map) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return owner.get(path);
            ;
        }
        if (this.dynamic.containsKey(owner) && this.dynamic.get(owner).containsKey(path)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.dynamic.get(owner).get(path);
            ;
        }
        let field = this.field(owner, path);
        ;
        if (field ==
            null) {
            if (jr$has(owner, 'getVariableByName', 'setVariableByName')) {
                let value = owner.getVariableByName(path);
                ;
                if (value != GDVariableNameUtil.getInstance().NOT_FOUND) {
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return value;
                }
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.removed;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return field.get(owner);
        ;
    }
    //@Throws(Exception.constructor)
    has(owner, path) {
        if (path.indexOf('.') > 0) {
            let dot = path.indexOf('.');
            ;
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.has(owner, path.substring(0, dot)) && this.has(this.get(owner, path.substring(0, dot)), path.substring((dot + 1 | 0)));
        }
        let value = this.get(owner, path);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return value != this.removed && value !=
            null;
    }
    //@Throws(Exception.constructor)
    set(owner, path, value) {
        if ((path.length === 0)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let dot = path.indexOf('.');
        ;
        if (dot > 0) {
            let name = path.substring(0, dot);
            ;
            if (!this.has(owner, name)) {
                this.set(owner, name, new HashMap());
            }
            this.set(this.get(owner, name), path.substring((dot + 1 | 0)), value);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (globalThis.Array.isArray(owner) && /\p{Nd}/u.test(path[0]) && value != this.removed) {
            let index = Integer.parseInt(path);
            ;
            if (index >= 0 && index < Array.getLength(owner)) {
                Array.set(owner, index, GDInstructionVariables.convert(jr$class(owner).getComponentType(), value));
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
        }
        if (owner instanceof Map) {
            let values = owner;
            ;
            if (value == this.removed) {
                values.remove(path);
            }
            else {
                values.put(path, value);
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let field = this.field(owner, path);
        ;
        if (field ==
            null
            && value != this.removed && jr$has(owner, 'getVariableByName', 'setVariableByName') && owner.setVariableByName(path, value)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (field !=
            null
            && value != this.removed && !Modifier.isFinal(field.getModifiers()) && (!field.getType().isPrimitive() || !(((value) => typeof value === 'string' || value instanceof String)(value))) && (!globalThis.Array.isArray(value) || field.getType().isAssignableFrom(jr$class(value)))) {
            field.set(owner, GDInstructionVariables.convert(field.getType(), value));
            if (this.dynamic.containsKey(owner)) {
                this.dynamic.get(owner).remove(path);
            }
        }
        else {
            this.putDynamic(owner, path, value);
        }
    }
    putDynamic(owner, path, value) {
        if (!this.dynamic.containsKey(owner)) {
            this.dynamic.put(owner, new HashMap());
        }
        this.dynamic.get(owner).put(path, value);
    }
    //@Throws(Exception.constructor)
    appendAll(owner, source, name) {
        let array = this.get(owner, source);
        ;
        let target = this.get(owner, name);
        ;
        if (((value) => globalThis.Array.isArray(value))(array) && ((value) => globalThis.Array.isArray(value))(target)) {
            let rows = array;
            ;
            let previous = target;
            ;
            let joined = new globalThis.Array((previous.length + rows.length | 0)).fill(null);
            ;
            System.arraycopy(previous, 0, joined, 0, previous.length);
            for (let index = 0; index < rows.length; index++) {
                joined[previous.length + index] = Arrays.copyOf(rows[index], rows[index].length);
            }
            this.set(owner, name, joined);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let start = Array.getLength(target);
        ;
        let size = Array.getLength(array);
        ;
        let result = Array.newInstance(jr$class(target).getComponentType(), (start + size | 0));
        ;
        System.arraycopy(target, 0, result, 0, start);
        for (let i = 0; i < size; i++) {
            let value = Array.get(array, i);
            ;
            if (((value) => globalThis.Array.isArray(value))(value)) {
                Array.set(result, (start + i | 0), Arrays.copyOf(value, value.length));
            }
            else {
                Array.set(result, (start + i | 0), value);
            }
        }
        this.set(owner, name, result);
    }
    //@Throws(Exception.constructor)
    reorder(owner, name, shuffle) {
        let array = this.get(owner, name);
        ;
        for (let i = Array.getLength(array) - 1 | 0; i > 0; i--) {
            if (shuffle) {
                let pick = jr$d2i(Math.random() * (i + 1 | 0));
                ;
                let value = Array.get(array, i);
                ;
                Array.set(array, i, Array.get(array, pick));
                Array.set(array, pick, value);
            }
            else {
                let minimum = i;
                ;
                for (let j = 0; j < i; j++) {
                    if (jr$pd(Array.get(array, j).toString()) < jr$pd(Array.get(array, minimum).toString())) {
                        minimum = j;
                    }
                }
                let value = Array.get(array, i);
                ;
                Array.set(array, i, Array.get(array, minimum));
                Array.set(array, minimum, value);
            }
        }
    }
    //@Throws(Exception.constructor)
    pushString(owner, path, value) {
        let current = this.get(owner, path);
        ;
        let size = (current !=
            null
            && globalThis.Array.isArray(current) ? Array.getLength(current) : 0);
        ;
        let result = new globalThis.Array((size + 1 | 0)).fill(null);
        ;
        for (let index = 0; index < size; index++) {
            result[index] = String(Array.get(current, index));
        }
        result[size] = value;
        this.set(owner, path, result);
    }
    //@Throws(Exception.constructor)
    removeChild(owner, path, child) {
        if (this.has(owner, path)) {
            this.set(this.get(owner, path), child, this.removed);
        }
    }
    //@Throws(Exception.constructor)
    childKeys(owner, path) {
        if (!this.has(owner, path)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return [];
        }
        let value = this.get(owner, path);
        ;
        if (value instanceof Map) {
            let names = new ArrayList();
            ;
            for (const key of value.keySet()) {
                names.add(String(key));
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return names.toArray([]);
            ;
        }
        if (globalThis.Array.isArray(value) || value instanceof ArrayList || value instanceof BasicArrayList) {
            let indices = new globalThis.Array(this.count(owner, path)).fill(null);
            ;
            for (let index = 0; index < indices.length; index++) {
                indices[index] = index.toString();
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return indices;
        }
        if (((value) => typeof value === 'string' || value instanceof String)(value) || ((value) => typeof value === 'boolean' || value instanceof Boolean)(value) || ((value) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return [];
        }
        let names = new ArrayList();
        ;
        for (const field of jr$class(value).getFields()) {
            if (!Modifier.isStatic(field.getModifiers())) {
                names.add(field.getName());
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.structureKeys(value, names.toArray([]));
        ;
    }
    //@Throws(Exception.constructor)
    structureKeys(structure, declared) {
        let names = new ArrayList();
        ;
        for (const name of declared) {
            if (this.has(structure, name)) {
                names.add(name);
            }
        }
        if (this.dynamic.containsKey(structure)) {
            for (const name of this.dynamic.get(structure).keySet()) {
                if (!names.contains(name) && this.has(structure, name)) {
                    names.add(name);
                }
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return names.toArray([]);
        ;
    }
    //@Throws(Exception.constructor)
    count(owner, name) {
        if (!this.has(owner, name)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0;
        }
        let value = this.get(owner, name);
        ;
        if (globalThis.Array.isArray(value)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return Array.getLength(value);
            ;
        }
        if (value instanceof Map) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return value.size();
            ;
        }
        if (value instanceof ArrayList) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return value.size();
            ;
        }
        if (value instanceof BasicArrayList) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return value.size();
            ;
        }
        if (((value) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value) || ((value) => typeof value === 'string' || value instanceof String)(value) || ((value) => typeof value === 'boolean' || value instanceof Boolean)(value)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0;
        }
        let count = 0;
        ;
        for (const field of jr$class(value).getDeclaredFields()) {
            if (Modifier.isPublic(field.getModifiers()) && !Modifier.isStatic(field.getModifiers()) && this.has(value, field.getName())) {
                count = count + 1 | 0;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return count;
    }
    //@Throws(Exception.constructor)
    removeAt(owner, path, index) {
        if (!this.has(owner, path)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let current = this.get(owner, path);
        ;
        if (!globalThis.Array.isArray(current) && !(current instanceof BasicArrayList) && !(current instanceof ArrayList)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let size = this.count(owner, path);
        ;
        let position = (index < 0 ? Math.max(0, (size + index | 0)) : index);
        ;
        if (position >= size) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (current instanceof ArrayList) {
            current.removeByIndex(position);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.resize(owner, path, position, 0, false);
    }
    //@Throws(Exception.constructor)
    resize(owner, name, index, number, push) {
        if (!this.has(owner, name)) {
            if (push) {
                this.set(owner, name, [number]);
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let array = this.get(owner, name);
        ;
        let size = this.count(owner, name);
        ;
        if (!push && (index < 0 || index >= size)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (array instanceof BasicArrayList) {
            let list = array;
            ;
            if (push) {
                list.add((number));
            }
            else {
                list.remove(index);
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let type = jr$class(array).getComponentType();
        ;
        if (type ==
            null) {
            throw new IllegalArgumentException("Expected array " + name);
        }
        let result = Array.newInstance(type, (push ? (size + 1 | 0) : (size - 1 | 0)));
        ;
        if (push) {
            System.arraycopy(array, 0, result, 0, size);
            Array.set(result, size, GDInstructionVariables.convert(type, number));
        }
        else {
            System.arraycopy(array, 0, result, 0, index);
            System.arraycopy(array, (index + 1 | 0), result, index, (size - index - 1 | 0));
        }
        this.set(owner, name, result);
    }
    //@Throws(Exception.constructor)
    collect(owner, anyType, layers) {
        let list = anyType + "GDGameLayerList";
        ;
        if (this.has(owner, list)) {
            this.collectList(this.get(owner, list), layers);
        }
        else if (this.has(owner, list + "OfList")) {
            this.collectList(this.get(owner, list + "OfList"), layers);
        }
        else if (owner instanceof GDSceneGlobals) {
            let state = owner.instructions;
            ;
            if (state.layerListMap.containsKey(anyType)) {
                this.collectList(state.layerListMap.get(anyType), layers);
            }
        }
    }
    collectList(list, layers) {
        for (let index = 0; index < list.size(); index++) {
            let element = list.get(index);
            ;
            if (element instanceof GDGameLayer) {
                layers.add(element);
            }
            else if (element instanceof BasicArrayList) {
                this.collectList(element, layers);
            }
        }
    }
}
