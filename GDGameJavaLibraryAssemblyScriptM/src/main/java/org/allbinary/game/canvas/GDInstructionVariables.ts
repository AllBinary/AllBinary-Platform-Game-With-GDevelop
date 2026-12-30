// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.lang.reflect.Array
// import java.lang.reflect.Field
// import java.lang.reflect.Modifier
// import java.util.ArrayList
// import java.util.Arrays
// import java.util.HashMap
// import java.util.Map
// import java.util.WeakHashMap
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.util.BasicArrayList

@global export class GDInstructionVariables extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDInstructionVariables";
    }
    dynamic: JWeakHashMap | null = null;
    fields: JHashMap | null = null;
    removed: Object | null = null;

    jfields_GDInstructionVariables(): void {
    this.dynamic = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.fields = new JHashMap().jinit_JHashMap_0();
    this.removed = new JObject();
    }

    jinit_GDInstructionVariables_0(): GDInstructionVariables {
        super.jinit_JObject_0();
        this.jfields_GDInstructionVariables();
        return this;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.dynamic!.clear(); if (JThrowable.pending !== null) return;
    }
    

    field(owner: Object | null, key: string | null): JField | null {
        if (JThrowable.pending !== null) return null;
        let type: JClass | null = JObject.jclassOf(owner); if (JThrowable.pending !== null) return null;
        if (!this.fields!.containsKey(type)) { if (JThrowable.pending !== null) return null;
            let names: JHashMap | null = new JHashMap().jinit_JHashMap_0(); if (JThrowable.pending !== null) return null;
            const jiterable_1 = type!.getFields(); if (JThrowable.pending !== null) return null;
            const jiterator_1 = jiterable_1!.iterator()!;
            while (jiterator_1.hasNext()) {
                let field: JField | null = changetype<JField | null>(jiterator_1.next());
                if (!Modifier.isStatic(field!.getModifiers())) { if (JThrowable.pending !== null) return null;
                    let previous: JField | null = changetype<JField | null>(names!.get(field!.getName())); if (JThrowable.pending !== null) return null;
                    if (previous == null || jnp(previous!.getDeclaringClass()).isAssignableFrom(field!.getDeclaringClass())) { if (JThrowable.pending !== null) return null;
                        names!.put(field!.getName(), field); if (JThrowable.pending !== null) return null;
                    } if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            this.fields!.put(type, names); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        if (!JString.isEmpty0(key) && JCharacter.isDigit(JString.charAt1(key, 0))) { if (JThrowable.pending !== null) return null;
            return jnp(this.fields!.get(type)).get(jstr("_") + jstr(key));
        } if (JThrowable.pending !== null) return null;
        return jnp(this.fields!.get(type)).get(key);
    }
    

    get(owner: Object | null, path: string | null): Object | null {
        if (JThrowable.pending !== null) return null;
        if (owner == null || owner == this.removed) {
            return this.removed;
        }
        let dot: i32 = JString.indexOf1(path, (<u16>0x2E)); if (JThrowable.pending !== null) return null;
        if (dot > 0) {
            return this.get(this.get(owner, JString.substring2(path, 0, dot)), JString.substring1(path, dot + 1));
        } if (JThrowable.pending !== null) return null;
        if (jnp(JObject.jclassOf(owner)).isArray() && !JString.isEmpty0(path) && JCharacter.isDigit(JString.charAt1(path, 0))) { if (JThrowable.pending !== null) return null;
            let index: i32 = JInteger.parseInt1(path); if (JThrowable.pending !== null) return null;
            if (index >= 0 && index < Array.getLength(owner)) { if (JThrowable.pending !== null) return null;
                return Array.get(owner, index);
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        if (((owner instanceof JArrayList) || (owner instanceof BasicArrayList)) && !JString.isEmpty0(path) && JCharacter.isDigit(JString.charAt1(path, 0))) { if (JThrowable.pending !== null) return null;
            let index: i32 = JInteger.parseInt1(path); if (JThrowable.pending !== null) return null;
            if ((owner instanceof JArrayList)) {
                let list: JArrayList | null = changetype<JArrayList | null>(owner);
                return (index < list!.size() ? list!.get(index) : this.removed);
            } if (JThrowable.pending !== null) return null;
            let list: BasicArrayList | null = changetype<BasicArrayList | null>(owner);
            return (index < list!.size() ? list!.get(index) : this.removed);
        } if (JThrowable.pending !== null) return null;
        if ((owner instanceof JMap)) {
            return (changetype<JMap | null>(owner))!.get(path);
        } if (JThrowable.pending !== null) return null;
        if (this.dynamic!.containsKey(owner) && jnp(this.dynamic!.get(owner)).containsKey(path)) { if (JThrowable.pending !== null) return null;
            return jnp(this.dynamic!.get(owner)).get(path);
        } if (JThrowable.pending !== null) return null;
        let field: JField | null = this.field(owner, path); if (JThrowable.pending !== null) return null;
        if (field == null) {
            if ((owner instanceof GDVariableNames)) {
                let value: Object | null = (changetype<GDVariableNames | null>(owner))!.getVariableByName(path); if (JThrowable.pending !== null) return null;
                if (value != changetype<Object | null>(jnp<GDVariableNameUtil | null>(GDVariableNameUtil.getInstance()).NOT_FOUND)) { if (JThrowable.pending !== null) return null;
                    return value;
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            return this.removed;
        } if (JThrowable.pending !== null) return null;
        return field!.get(owner);
    }
    

    has(owner: Object | null, path: string | null): bool {
        if (JThrowable.pending !== null) return false;
        if (JString.indexOf1(path, (<u16>0x2E)) > 0) { if (JThrowable.pending !== null) return false;
            let dot: i32 = JString.indexOf1(path, (<u16>0x2E)); if (JThrowable.pending !== null) return false;
            return this.has(owner, JString.substring2(path, 0, dot)) && this.has(this.get(owner, JString.substring2(path, 0, dot)), JString.substring1(path, dot + 1));
        } if (JThrowable.pending !== null) return false;
        let value: Object | null = this.get(owner, path); if (JThrowable.pending !== null) return false;
        return value != this.removed && value != null;
    }
    

    static convert(type: JClass | null, value: Object | null): Object | null {
        if (JThrowable.pending !== null) return null;
        if (type == JClass.ofName("String")) {
            return JObject.jtoString(value);
        } if (JThrowable.pending !== null) return null;
        if ((value instanceof JNumber)) {
            let number: JNumber | null = changetype<JNumber | null>(value);
            if (type == JInteger.TYPE) {
                return number!.intValue();
            } if (JThrowable.pending !== null) return null;
            if (type == JLong.TYPE) {
                return number!.longValue();
            } if (JThrowable.pending !== null) return null;
            if (type == JFloat.TYPE) {
                return number!.floatValue();
            } if (JThrowable.pending !== null) return null;
            if (type == JDouble.TYPE) {
                return number!.doubleValue();
            } if (JThrowable.pending !== null) return null;
            if (type == JShort.TYPE) {
                return number!.shortValue();
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return value;
    }
    

    set(owner: Object | null, path: string | null, value: Object | null): void {
        if (JThrowable.pending !== null) return;
        if (JString.isEmpty0(path)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let dot: i32 = JString.indexOf1(path, (<u16>0x2E)); if (JThrowable.pending !== null) return;
        if (dot > 0) {
            let name: string | null = JString.substring2(path, 0, dot); if (JThrowable.pending !== null) return;
            if (!this.has(owner, name)) { if (JThrowable.pending !== null) return;
                this.set(owner, name, new JHashMap().jinit_JHashMap_0()); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.set(this.get(owner, name), JString.substring1(path, dot + 1), value); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (jnp(JObject.jclassOf(owner)).isArray() && JCharacter.isDigit(JString.charAt1(path, 0)) && value != this.removed) { if (JThrowable.pending !== null) return;
            let index: i32 = JInteger.parseInt1(path); if (JThrowable.pending !== null) return;
            if (index >= 0 && index < Array.getLength(owner)) { if (JThrowable.pending !== null) return;
                Array.set(owner, index, GDInstructionVariables.convert(jnp(JObject.jclassOf(owner)).getComponentType(), value)); if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if ((owner instanceof JMap)) {
            let values: JMap | null = changetype<JMap | null>(owner);
            if (value == this.removed) {
                values!.remove1(path); if (JThrowable.pending !== null) return;
            } else {
                values!.put(path, value); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let field: JField | null = this.field(owner, path); if (JThrowable.pending !== null) return;
        if (field == null && value != this.removed && (owner instanceof GDVariableNames) && (changetype<GDVariableNames | null>(owner))!.setVariableByName(path, value)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (field != null && value != this.removed && !Modifier.isFinal(field!.getModifiers()) && (!jnp(field!.getType()).isPrimitive() || !((value instanceof String))) && (!jnp(JObject.jclassOf(value)).isArray() || jnp(field!.getType()).isAssignableFrom(JObject.jclassOf(value)))) { if (JThrowable.pending !== null) return;
            field!.set2(owner, GDInstructionVariables.convert(field!.getType(), value)); if (JThrowable.pending !== null) return;
            if (this.dynamic!.containsKey(owner)) { if (JThrowable.pending !== null) return;
                jnp(this.dynamic!.get(owner)).remove(path); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            this.putDynamic(owner, path, value); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    putDynamic(owner: Object | null, path: string | null, value: Object | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.dynamic!.containsKey(owner)) { if (JThrowable.pending !== null) return;
            this.dynamic!.put(owner, new JHashMap().jinit_JHashMap_0()); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        jnp(this.dynamic!.get(owner)).put(path, value); if (JThrowable.pending !== null) return;
    }
    

    appendAll(owner: Object | null, source: string | null, name: string | null): void {
        if (JThrowable.pending !== null) return;
        let array: Object | null = this.get(owner, source); if (JThrowable.pending !== null) return;
        let target: Object | null = this.get(owner, name); if (JThrowable.pending !== null) return;
        if ((array != null /* Java instanceof an array type */) && (target != null /* Java instanceof an array type */)) {
            let rows: StaticArray<StaticArray<string | null> | null> | null = changetype<StaticArray<StaticArray<string | null> | null> | null>(array);
            let previous: StaticArray<StaticArray<string | null> | null> | null = changetype<StaticArray<StaticArray<string | null> | null> | null>(target);
            let joined: StaticArray<StaticArray<string | null> | null> | null = new StaticArray<StaticArray<string | null> | null>(previous!.length + rows!.length);
            JSystem.arraycopy(previous, 0, joined, 0, previous!.length); if (JThrowable.pending !== null) return;
            for (let index: i32 = 0; index < rows!.length; index++) {
                JArrays.put(joined, previous!.length + index, JArrays.copyOf(JArrays.get(rows, index), JArrays.lenp(JArrays.get(rows, index)))); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.set(owner, name, joined); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let start: i32 = Array.getLength(target); if (JThrowable.pending !== null) return;
        let size: i32 = Array.getLength(array); if (JThrowable.pending !== null) return;
        let result: Object | null = Array.newInstance(jnp(JObject.jclassOf(target)).getComponentType(), start + size); if (JThrowable.pending !== null) return;
        JSystem.arraycopy(target, 0, result, 0, start); if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < size; i++) {
            let value: Object | null = Array.get(array, i); if (JThrowable.pending !== null) return;
            if ((value != null /* Java instanceof an array type */)) {
                Array.set(result, start + i, JArrays.copyOf(changetype<StaticArray<string | null> | null>(value), (changetype<StaticArray<string | null> | null>(value))!.length)); if (JThrowable.pending !== null) return;
            } else {
                Array.set(result, start + i, value); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.set(owner, name, result); if (JThrowable.pending !== null) return;
    }
    

    reorder(owner: Object | null, name: string | null, shuffle: bool): void {
        if (JThrowable.pending !== null) return;
        let array: Object | null = this.get(owner, name); if (JThrowable.pending !== null) return;
        for (let i: i32 = Array.getLength(array) - 1; (i > 0) && JThrowable.pending === null; i--) {
            if (shuffle) {
                let pick: i32 = JMath.toInt((JMath.random() * (<f64>((i + 1))))); if (JThrowable.pending !== null) return;
                let value: Object | null = Array.get(array, i); if (JThrowable.pending !== null) return;
                Array.set(array, i, Array.get(array, pick)); if (JThrowable.pending !== null) return;
                Array.set(array, pick, value); if (JThrowable.pending !== null) return;
            } else {
                let minimum: i32 = i;
                for (let j: i32 = 0; j < i; j++) {
                    if (JDouble.parseDouble(JObject.jtoString(Array.get(array, j))) < JDouble.parseDouble(JObject.jtoString(Array.get(array, minimum)))) { if (JThrowable.pending !== null) return;
                        minimum = j;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                let value: Object | null = Array.get(array, i); if (JThrowable.pending !== null) return;
                Array.set(array, i, Array.get(array, minimum)); if (JThrowable.pending !== null) return;
                Array.set(array, minimum, value); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    pushString(owner: Object | null, path: string | null, value: string | null): void {
        if (JThrowable.pending !== null) return;
        let current: Object | null = this.get(owner, path); if (JThrowable.pending !== null) return;
        let size: i32 = (current != null && jnp(JObject.jclassOf(current)).isArray() ? Array.getLength(current) : 0); if (JThrowable.pending !== null) return;
        let result: StaticArray<string | null> | null = new StaticArray<string | null>(size + 1);
        for (let index: i32 = 0; index < size; index++) {
            JArrays.put(result, index, JString.valueOf1(Array.get(current, index))); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        JArrays.put(result, size, value); if (JThrowable.pending !== null) return;
        this.set(owner, path, result); if (JThrowable.pending !== null) return;
    }
    

    removeChild(owner: Object | null, path: string | null, child: string | null): void {
        if (JThrowable.pending !== null) return;
        if (this.has(owner, path)) { if (JThrowable.pending !== null) return;
            this.set(this.get(owner, path), child, this.removed); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    childKeys(owner: Object | null, path: string | null): StaticArray<string | null> | null {
        if (JThrowable.pending !== null) return null;
        if (!this.has(owner, path)) { if (JThrowable.pending !== null) return null;
            return changetype<StaticArray<string | null> | null>(new StaticArray<string | null>(0));
        } if (JThrowable.pending !== null) return null;
        let value: Object | null = this.get(owner, path); if (JThrowable.pending !== null) return null;
        if ((value instanceof JMap)) {
            let names: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return null;
            const jiterable_2 = (changetype<JMap | null>(value))!.keySet(); if (JThrowable.pending !== null) return null;
            const jiterator_2 = jiterable_2!.iterator()!;
            while (jiterator_2.hasNext()) {
                let key: Object | null = changetype<Object | null>(jiterator_2.next());
                names!.add1(JString.valueOf1(key)); if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            return names!.toArray1(new StaticArray<string | null>(0));
        } if (JThrowable.pending !== null) return null;
        if (jnp(JObject.jclassOf(value)).isArray() || (value instanceof JArrayList) || (value instanceof BasicArrayList)) { if (JThrowable.pending !== null) return null;
            let indices: StaticArray<string | null> | null = new StaticArray<string | null>(this.count(owner, path)); if (JThrowable.pending !== null) return null;
            for (let index: i32 = 0; index < indices!.length; index++) {
                JArrays.put(indices, index, JInteger.toString1(index)); if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            return indices;
        } if (JThrowable.pending !== null) return null;
        if ((value instanceof String) || (value instanceof JBoolean) || (value instanceof JNumber)) {
            return changetype<StaticArray<string | null> | null>(new StaticArray<string | null>(0));
        }
        let names: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return null;
        const jiterable_3 = jnp(JObject.jclassOf(value)).getFields(); if (JThrowable.pending !== null) return null;
        const jiterator_3 = jiterable_3!.iterator()!;
        while (jiterator_3.hasNext()) {
            let field: JField | null = changetype<JField | null>(jiterator_3.next());
            if (!Modifier.isStatic(field!.getModifiers())) { if (JThrowable.pending !== null) return null;
                names!.add1(field!.getName()); if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.structureKeys(value, names!.toArray1(new StaticArray<string | null>(0)));
    }
    

    structureKeys(structure: Object | null, declared: StaticArray<string | null> | null): StaticArray<string | null> | null {
        if (JThrowable.pending !== null) return null;
        let names: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return null;
        const jiterable_4 = declared;
        for (let jindex_4: i32 = 0; jindex_4 < jiterable_4!.length; jindex_4++) {
            let name: string | null = jiterable_4![jindex_4];
            if (this.has(structure, name)) { if (JThrowable.pending !== null) return null;
                names!.add1(name); if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        if (this.dynamic!.containsKey(structure)) { if (JThrowable.pending !== null) return null;
            const jiterable_5 = jnp(this.dynamic!.get(structure)).keySet(); if (JThrowable.pending !== null) return null;
            const jiterator_5 = jiterable_5!.iterator()!;
            while (jiterator_5.hasNext()) {
                let name: string | null = changetype<string | null>(jiterator_5.next());
                if (!names!.contains(name) && this.has(structure, name)) { if (JThrowable.pending !== null) return null;
                    names!.add1(name); if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return names!.toArray1(new StaticArray<string | null>(0));
    }
    

    count(owner: Object | null, name: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        if (!this.has(owner, name)) { if (JThrowable.pending !== null) return 0;
            return 0;
        } if (JThrowable.pending !== null) return 0;
        let value: Object | null = this.get(owner, name); if (JThrowable.pending !== null) return 0;
        if (jnp(JObject.jclassOf(value)).isArray()) { if (JThrowable.pending !== null) return 0;
            return Array.getLength(value);
        } if (JThrowable.pending !== null) return 0;
        if ((value instanceof JMap)) {
            return (changetype<JMap | null>(value))!.size();
        } if (JThrowable.pending !== null) return 0;
        if ((value instanceof JArrayList)) {
            return (changetype<JArrayList | null>(value))!.size();
        } if (JThrowable.pending !== null) return 0;
        if ((value instanceof BasicArrayList)) {
            return (changetype<BasicArrayList | null>(value))!.size();
        } if (JThrowable.pending !== null) return 0;
        if ((value instanceof JNumber) || (value instanceof String) || (value instanceof JBoolean)) {
            return 0;
        }
        let count: i32 = 0;
        const jiterable_6 = jnp(JObject.jclassOf(value)).getDeclaredFields(); if (JThrowable.pending !== null) return 0;
        const jiterator_6 = jiterable_6!.iterator()!;
        while (jiterator_6.hasNext()) {
            let field: JField | null = changetype<JField | null>(jiterator_6.next());
            if (Modifier.isPublic(field!.getModifiers()) && !Modifier.isStatic(field!.getModifiers()) && this.has(value, field!.getName())) { if (JThrowable.pending !== null) return 0;
                count++;
            } if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return count;
    }
    

    removeAt(owner: Object | null, path: string | null, index: i32): void {
        if (JThrowable.pending !== null) return;
        if (!this.has(owner, path)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let current: Object | null = this.get(owner, path); if (JThrowable.pending !== null) return;
        if (!jnp(JObject.jclassOf(current)).isArray() && !((current instanceof BasicArrayList)) && !((current instanceof JArrayList))) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let size: i32 = this.count(owner, path); if (JThrowable.pending !== null) return;
        let position: i32 = (index < 0 ? JMath.max(0, size + index) : index); if (JThrowable.pending !== null) return;
        if (position >= size) {
            return;
        }
        if ((current instanceof JArrayList)) {
            (changetype<JArrayList | null>(current))!.remove1(position); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.resize(owner, path, position, 0, false); if (JThrowable.pending !== null) return;
    }
    

    resize(owner: Object | null, name: string | null, index: i32, number: f64, push: bool): void {
        if (JThrowable.pending !== null) return;
        if (!this.has(owner, name)) { if (JThrowable.pending !== null) return;
            if (push) {
                this.set(owner, name, StaticArray.fromArray<f64>([number])); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let array: Object | null = this.get(owner, name); if (JThrowable.pending !== null) return;
        let size: i32 = this.count(owner, name); if (JThrowable.pending !== null) return;
        if (!push && (index < 0 || index >= size)) {
            return;
        }
        if ((array instanceof BasicArrayList)) {
            let list: BasicArrayList | null = changetype<BasicArrayList | null>(array);
            if (push) {
                list!.add(JDouble.valueOf1(number)); if (JThrowable.pending !== null) return;
            } else {
                list!.remove(index); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let type: JClass | null = jnp(JObject.jclassOf(array)).getComponentType(); if (JThrowable.pending !== null) return;
        if (type == null) {
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Expected array ") + jstr(name))); return; }
        } if (JThrowable.pending !== null) return;
        let result: Object | null = Array.newInstance(type, (push ? size + 1 : size - 1)); if (JThrowable.pending !== null) return;
        if (push) {
            JSystem.arraycopy(array, 0, result, 0, size); if (JThrowable.pending !== null) return;
            Array.set(result, size, GDInstructionVariables.convert(type, jbox(number))); if (JThrowable.pending !== null) return;
        } else {
            JSystem.arraycopy(array, 0, result, 0, index); if (JThrowable.pending !== null) return;
            JSystem.arraycopy(array, index + 1, result, index, size - index - 1); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.set(owner, name, result); if (JThrowable.pending !== null) return;
    }
    

    collect(owner: Object | null, anyType: string | null, layers: JArrayList | null): void {
        if (JThrowable.pending !== null) return;
        let list: string | null = jstr(anyType) + jstr("GDGameLayerList");
        if (this.has(owner, list)) { if (JThrowable.pending !== null) return;
            this.collectList(changetype<BasicArrayList | null>(this.get(owner, list)), layers); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if (this.has(owner, jstr(list) + jstr("OfList"))) { if (JThrowable.pending !== null) return;
            this.collectList(changetype<BasicArrayList | null>(this.get(owner, jstr(list) + jstr("OfList"))), layers); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if ((owner instanceof GDSceneGlobals)) {
            let state: GDInstructionState | null = (changetype<GDSceneGlobals | null>(owner))!.instructions;
            if (state!.layerListMap!.containsKey(anyType)) { if (JThrowable.pending !== null) return;
                this.collectList(state!.layerListMap!.get(anyType), layers); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } } } if (JThrowable.pending !== null) return;
    }
    

    collectList(list: BasicArrayList | null, layers: JArrayList | null): void {
        if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; (index < list!.size()) && JThrowable.pending === null; index++) {
            let element: Object | null = list!.get(index); if (JThrowable.pending !== null) return;
            if ((element instanceof GDGameLayer)) {
                layers!.add1(changetype<GDGameLayer | null>(element)); if (JThrowable.pending !== null) return;
            } else if ((element instanceof BasicArrayList)) {
                this.collectList(changetype<BasicArrayList | null>(element), layers); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

