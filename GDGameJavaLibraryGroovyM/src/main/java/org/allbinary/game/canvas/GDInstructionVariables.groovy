/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.lang.reflect.Array;
import java.lang.reflect.Field;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;
import java.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.util.BasicArrayList;

/** Bind dynamic GDevelop variable paths to public fields on generated objects.  * Members added at runtime have no generated field and live with their owner. */
@groovy.transform.CompileStatic
final class GDInstructionVariables {
    private final WeakHashMap<Object, HashMap<String, Object>> dynamic = new WeakHashMap<>();

    private final HashMap<Class<?>, HashMap<String, Field>> fields = new HashMap<>();

    private final Object removed = new Object();

    @groovy.transform.PackageScope void reset() {
        this.dynamic.clear();
    }

    private Field field(final Object owner, final String key) {
        final Class<?> type = owner.getClass();
        if (!this.fields.containsKey(type)) {
            final HashMap<String, Field> names = new HashMap<>();
            for (final Field field : type.getFields()) {
                if (!Modifier.isStatic(field.getModifiers())) {
                    // A generated object variable can shadow a field inherited from GDObject.
                    final Field previous = names.get(field.getName());
                    if (previous == null || previous.getDeclaringClass().isAssignableFrom(field.getDeclaringClass())) {
                        names.put(field.getName(), field);
                    }
                }
            }
            this.fields.put(type, names);
        }
        if (!key.isEmpty() && Character.isDigit(key.charAt(0))) {
            return this.fields.get(type).get('_' + key);
        }
        return this.fields.get(type).get(key);
    }

    @groovy.transform.PackageScope Object get(final Object owner, final String path) throws Exception {
        // A missing intermediate key cannot supply a child field (for example a new inventory item).
        if (owner == null || owner === this.removed) {
            return this.removed;
        }
        final int dot = path.indexOf(((int) ('.' as char)));
        if (dot > 0) {
            return this.get(this.get(owner, path.substring(0, dot)), path.substring(dot + 1));
        }
        if (owner.getClass().isArray() && !path.isEmpty() && Character.isDigit(path.charAt(0))) {
            final int index = Integer.parseInt(path);
            if (index >= 0 && index < Array.getLength(owner)) {
                return Array.get(owner, index);
            }
        }
        if ((owner instanceof ArrayList || owner instanceof BasicArrayList) && !path.isEmpty() && Character.isDigit(path.charAt(0))) {
            final int index = Integer.parseInt(path);
            if (owner instanceof ArrayList) {
                final ArrayList<?> list = ((ArrayList<?>) owner);
                return index < list.size() ? list.get(index) : this.removed;
            }
            final BasicArrayList list = ((BasicArrayList) owner);
            return index < list.size() ? list.get(index) : this.removed;
        }
        if (owner instanceof Map) {
            return (((Map<?, ?>) owner)).get(path);
        }
        if (this.dynamic.containsKey(owner) && this.dynamic.get(owner).containsKey(path)) {
            return this.dynamic.get(owner).get(path);
        }
        final Field field = this.field(owner, path);
        if (field == null) {
            if (owner instanceof GDVariableNames) {
                final Object value = (((GDVariableNames) owner)).getVariableByName(path);
                if (value !== GDVariableNameUtil.getInstance().@NOT_FOUND) {
                    return value;
                }
            }
            return this.removed;
        }
        return field.get(owner);
    }

    @groovy.transform.PackageScope boolean has(final Object owner, final String path) throws Exception {
        if (path.indexOf(((int) ('.' as char))) > 0) {
            final int dot = path.indexOf(((int) ('.' as char)));
            return this.has(owner, path.substring(0, dot)) && this.has(this.get(owner, path.substring(0, dot)), path.substring(dot + 1));
        }
        final Object value = this.get(owner, path);
        return value !== this.removed && value != null;
    }

    private static Object convert(final Class<?> type, final Object value) {
        if (type === String.class) {
            return value.toString();
        }
        if (value instanceof Number) {
            final Number number = ((Number) value);
            if (type === Integer.TYPE) {
                return number.intValue();
            }
            if (type === Long.TYPE) {
                return number.longValue();
            }
            if (type === Float.TYPE) {
                return number.floatValue();
            }
            if (type === Double.TYPE) {
                return number.doubleValue();
            }
            if (type === Short.TYPE) {
                return number.shortValue();
            }
        }
        return value;
    }

    @SuppressWarnings('unchecked')
    @groovy.transform.PackageScope void set(final Object owner, final String path, final Object value) throws Exception {
        if (path.isEmpty()) {
            return;
        }
        final int dot = path.indexOf(((int) ('.' as char)));
        if (dot > 0) {
            final String name = path.substring(0, dot);
            if (!this.has(owner, name)) {
                this.set(owner, name, new HashMap<String, Object>());
            }
            this.set(this.get(owner, name), path.substring(dot + 1), value);
            return;
        }
        if (owner.getClass().isArray() && Character.isDigit(path.charAt(0)) && value !== this.removed) {
            final int index = Integer.parseInt(path);
            if (index >= 0 && index < Array.getLength(owner)) {
                Array.set(owner, index, GDInstructionVariables.convert(owner.getClass().getComponentType(), value));
                return;
            }
        }
        if (owner instanceof Map) {
            final Map<String, Object> values = ((Map<String, Object>) owner);
            if (value === this.removed) {
                values.remove(path);
            } else {
                values.put(path, value);
            }
            return;
        }
        final Field field = this.field(owner, path);
        if (field == null && value !== this.removed && owner instanceof GDVariableNames && (((GDVariableNames) owner)).setVariableByName(path, value)) {
            return;
        }
        if (field != null && value !== this.removed && !Modifier.isFinal(field.getModifiers()) && (!field.getType().isPrimitive() || !(value instanceof String)) && (!value.getClass().isArray() || field.getType().isAssignableFrom(value.getClass()))) {
            field.set(owner, GDInstructionVariables.convert(field.getType(), value));
            if (this.dynamic.containsKey(owner)) {
                this.dynamic.get(owner).remove(path);
            }
        } else {
            this.putDynamic(owner, path, value);
        }
    }

    @groovy.transform.PackageScope void putDynamic(final Object owner, final String path, final Object value) {
        if (!this.dynamic.containsKey(owner)) {
            this.dynamic.put(owner, new HashMap<String, Object>());
        }
        this.dynamic.get(owner).put(path, value);
    }

    @groovy.transform.PackageScope void appendAll(final Object owner, final String source, final String name) throws Exception {
        final Object array = this.get(owner, source);
        final Object target = this.get(owner, name);
        if (array instanceof String[][] && target instanceof String[][]) {
            final String[][] rows = ((String[][]) array);
            final String[][] previous = ((String[][]) target);
            final String[][] joined = new String[previous.length + rows.length][];
            System.arraycopy(previous, 0, joined, 0, previous.length);
            for (int index = 0; index < rows.length; index++) {
                joined[previous.length + index] = Arrays.copyOf(rows[index], rows[index].length);
            }
            this.set(owner, name, joined);
            return;
        }
        final int start = Array.getLength(target);
        final int size = Array.getLength(array);
        final Object result = Array.newInstance(target.getClass().getComponentType(), start + size);
        System.arraycopy(target, 0, result, 0, start);
        for (int i = 0; i < size; i++) {
            final Object value = Array.get(array, i);
            if (value instanceof String[]) {
                Array.set(result, start + i, Arrays.copyOf(((String[]) value), (((String[]) value)).length));
            } else {
                Array.set(result, start + i, value);
            }
        }
        this.set(owner, name, result);
    }

    @groovy.transform.PackageScope void reorder(final Object owner, final String name, final boolean shuffle) throws Exception {
        final Object array = this.get(owner, name);
        for (int i = Array.getLength(array) - 1; i > 0; i--) {
            if (shuffle) {
                final int pick = ((int) (Math.random() * (i + 1)));
                final Object value = Array.get(array, i);
                Array.set(array, i, Array.get(array, pick));
                Array.set(array, pick, value);
            } else {
                int minimum = i;
                for (int j = 0; j < i; j++) {
                    if (Double.parseDouble(Array.get(array, j).toString()) < Double.parseDouble(Array.get(array, minimum).toString())) {
                        minimum = j;
                    }
                }
                final Object value = Array.get(array, i);
                Array.set(array, i, Array.get(array, minimum));
                Array.set(array, minimum, value);
            }
        }
    }

    @groovy.transform.PackageScope void pushString(final Object owner, final String path, final String value) throws Exception {
        final Object current = this.get(owner, path);
        final int size = current != null && current.getClass().isArray() ? Array.getLength(current) : 0;
        final String[] result = new String[size + 1];
        for (int index = 0; index < size; index++) {
            result[index] = String.valueOf(Array.get(current, index));
        }
        result[size] = value;
        this.set(owner, path, result);
    }

    @groovy.transform.PackageScope void removeChild(final Object owner, final String path, final String child) throws Exception {
        if (this.has(owner, path)) {
            this.set(this.get(owner, path), child, this.removed);
        }
    }

    @groovy.transform.PackageScope String[] childKeys(final Object owner, final String path) throws Exception {
        if (!this.has(owner, path)) {
            return new String[0];
        }
        final Object value = this.get(owner, path);
        if (value instanceof Map) {
            final ArrayList<String> names = new ArrayList<>();
            for (final Object key : (((Map<?, ?>) value)).keySet()) {
                names.add(String.valueOf(key));
            }
            return names.toArray(new String[0]);
        }
        if (value.getClass().isArray() || value instanceof ArrayList || value instanceof BasicArrayList) {
            final String[] indices = new String[this.count(owner, path)];
            for (int index = 0; index < indices.length; index++) {
                indices[index] = Integer.toString(index);
            }
            return indices;
        }
        if (value instanceof String || value instanceof Boolean || value instanceof Number) {
            return new String[0];
        }
        final ArrayList<String> names = new ArrayList<>();
        for (final Field field : value.getClass().getFields()) {
            if (!Modifier.isStatic(field.getModifiers())) {
                names.add(field.getName());
            }
        }
        return this.structureKeys(value, names.toArray(new String[0]));
    }

    @groovy.transform.PackageScope String[] structureKeys(final Object structure, final String[] declared) throws Exception {
        final ArrayList<String> names = new ArrayList<>();
        for (final String name : declared) {
            if (this.has(structure, name)) {
                names.add(name);
            }
        }
        if (this.dynamic.containsKey(structure)) {
            for (final String name : this.dynamic.get(structure).keySet()) {
                if (!names.contains(name) && this.has(structure, name)) {
                    names.add(name);
                }
            }
        }
        return names.toArray(new String[0]);
    }

    @groovy.transform.PackageScope int count(final Object owner, final String name) throws Exception {
        if (!this.has(owner, name)) {
            return 0;
        }
        final Object value = this.get(owner, name);
        if (value.getClass().isArray()) {
            return Array.getLength(value);
        }
        if (value instanceof Map) {
            return (((Map<?, ?>) value)).size();
        }
        if (value instanceof ArrayList) {
            return (((ArrayList<?>) value)).size();
        }
        if (value instanceof BasicArrayList) {
            return (((BasicArrayList) value)).size();
        }
        if (value instanceof Number || value instanceof String || value instanceof Boolean) {
            return 0;
        }
        int count = 0;
        for (final Field field : value.getClass().getDeclaredFields()) {
            if (Modifier.isPublic(field.getModifiers()) && !Modifier.isStatic(field.getModifiers()) && this.has(value, field.getName())) {
                count++;
            }
        }
        return count;
    }

    @groovy.transform.PackageScope void removeAt(final Object owner, final String path, final int index) throws Exception {
        if (!this.has(owner, path)) {
            return;
        }
        final Object current = this.get(owner, path);
        if (!current.getClass().isArray() && !(current instanceof BasicArrayList) && !(current instanceof ArrayList)) {
            return;
        }
        final int size = this.count(owner, path);
        final int position = index < 0 ? Math.max(0, size + index) : index;
        if (position >= size) {
            return;
        }
        if (current instanceof ArrayList) {
            (((ArrayList<?>) current)).remove(position);
            return;
        }
        this.resize(owner, path, position, 0, false);
    }

    @groovy.transform.PackageScope void resize(final Object owner, final String name, final int index, final double number, final boolean push) throws Exception {
        if (!this.has(owner, name)) {
            if (push) {
                this.set(owner, name, new double[] {number});
            }
            return;
        }
        final Object array = this.get(owner, name);
        final int size = this.count(owner, name);
        if (!push && (index < 0 || index >= size)) {
            return;
        }
        if (array instanceof BasicArrayList) {
            final BasicArrayList list = ((BasicArrayList) array);
            if (push) {
                list.add(Double.valueOf(number));
            } else {
                list.remove(index);
            }
            return;
        }
        final Class<?> type = array.getClass().getComponentType();
        if (type == null) {
            throw new IllegalArgumentException('Expected array ' + name);
        }
        final Object result = Array.newInstance(type, push ? size + 1 : size - 1);
        if (push) {
            System.arraycopy(array, 0, result, 0, size);
            Array.set(result, size, GDInstructionVariables.convert(type, number));
        } else {
            System.arraycopy(array, 0, result, 0, index);
            System.arraycopy(array, index + 1, result, index, size - index - 1);
        }
        this.set(owner, name, result);
    }

    @groovy.transform.PackageScope void collect(final Object owner, final String anyType, final ArrayList<GDGameLayer> layers) throws Exception {
        final String list = anyType + 'GDGameLayerList';
        if (this.has(owner, list)) {
            this.collectList(((BasicArrayList) this.get(owner, list)), layers);
        } else if (this.has(owner, list + 'OfList')) {
            this.collectList(((BasicArrayList) this.get(owner, list + 'OfList')), layers);
        } else if (owner instanceof GDSceneGlobals) {
            // GWT cannot enumerate fields. Use the same registered lists for picks and expressions.
            final GDInstructionState state = (((GDSceneGlobals) owner)).@instructions;
            if (state.@layerListMap.containsKey(anyType)) {
                this.collectList(state.@layerListMap.get(anyType), layers);
            }
        }
    }

    @groovy.transform.PackageScope void collectList(final BasicArrayList list, final ArrayList<GDGameLayer> layers) {
        for (int index = 0; index < list.size(); index++) {
            final Object element = list.get(index);
            if (element instanceof GDGameLayer) {
                layers.add(((GDGameLayer) element));
            } else if (element instanceof BasicArrayList) {
                this.collectList(((BasicArrayList) element), layers);
            }
        }
    }

}


