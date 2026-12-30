# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
import random
from java.lang.Number import Number
from java.lang.JavaBoxes import Short
from java.lang.JavaBoxes import Integer
from java.lang.JavaBoxes import Long
from java.lang.JavaBoxes import Float
from java.lang.JavaBoxes import Double
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


class GDInstructionVariables:

    def _init_fields(self) -> None:
        from java.util.HashMap import HashMap
        from java.util.WeakHashMap import WeakHashMap
        self.dynamic: WeakHashMap[object, HashMap[str, object]] = WeakHashMap()
        self.fields: HashMap[type, HashMap[str, Field]] = HashMap()
        self.removed: object = object()

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def reset(self) -> None:
        self.dynamic.clear()
    

    def field(self, owner: object, key: str) -> Field:
        from java.lang.reflect.Field import Field
        from java.util.HashMap import HashMap
        type_: type = type(owner)
        if not (self.fields.containsKey(type_)):
            names: HashMap[str, Field] = HashMap()
            for field in type_.getFields():
                if not (Modifier.isStatic(field.getModifiers())):
                    previous: Field = names.get(field.getName())
                    if previous is None or previous.getDeclaringClass().isAssignableFrom(field.getDeclaringClass()):
                        names.put(field.getName(), field)
            self.fields.put(type_, names)
        if not (java_predicate(key, "isEmpty")) and key[0].isdigit():
            return self.fields.get(type_).get("_" + (key if key is not None else "null"))
        return self.fields.get(type_).get(key)
    

    # throws Exception
    def get(self, owner: object, path: str) -> object:
        from org.allbinary.game.canvas.GDVariableNames import GDVariableNames
        from org.allbinary.game.canvas.GDVariableNameUtil import GDVariableNameUtil
        from java.lang.reflect.Field import Field
        from java.util.ArrayList import ArrayList
        from java.util.Map import Map
        from org.allbinary.util.BasicArrayList import BasicArrayList
        if owner is None or owner is self.removed:
            return self.removed
        dot: int = path.find('.')
        if dot > 0:
            return self.get(self.get(owner, java_substring(path, 0, dot)), java_substring(path, (_jw if (_jw := dot + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if java_predicate(type(owner), "isArray") and not (java_predicate(path, "isEmpty")) and path[0].isdigit():
            index: int = java_parse_int(path, 10)
            if index >= 0 and index < Array.getLength(owner):
                return Array.get(owner, index)
        if (isinstance(owner, ArrayList) or isinstance(owner, BasicArrayList)) and not (java_predicate(path, "isEmpty")) and path[0].isdigit():
            index: int = java_parse_int(path, 10)
            if isinstance(owner, ArrayList):
                list_: ArrayList[object] = owner
                return (list_.get(index) if index < list_.size() else self.removed)
            list_: BasicArrayList = owner
            return (list_.get(index) if index < list_.size() else self.removed)
        if isinstance(owner, Map):
            return (owner).get(path)
        if self.dynamic.containsKey(owner) and self.dynamic.get(owner).containsKey(path):
            return self.dynamic.get(owner).get(path)
        field: Field = self.field(owner, path)
        if field is None:
            if isinstance(owner, GDVariableNames):
                value: object = (owner).getVariableByName(path)
                if value is not GDVariableNameUtil.getInstance().NOT_FOUND:
                    return value
            return self.removed
        return field.get(owner)
    

    # throws Exception
    def has(self, owner: object, path: str) -> bool:
        if path.find('.') > 0:
            dot: int = path.find('.')
            return self.has(owner, java_substring(path, 0, dot)) and self.has(self.get(owner, java_substring(path, 0, dot)), java_substring(path, (_jw if (_jw := dot + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        value: object = self.get(owner, path)
        return value is not self.removed and value is not None
    

    @staticmethod
    def convert(type_: type, value: object) -> object:
        if type_ == type(""):
            return str(value)
        if isinstance(value, Number):
            number: Number = value
            if type_ == Integer.TYPE:
                return int(number)
            if type_ == Long.TYPE:
                return int(number)
            if type_ == Float.TYPE:
                return float(number)
            if type_ == Double.TYPE:
                return float(number)
            if type_ == Short.TYPE:
                return int(number)
        return value
    

    # throws Exception
    def set(self, owner: object, path: str, value: object) -> None:
        from org.allbinary.game.canvas.GDVariableNames import GDVariableNames
        from java.lang.reflect.Field import Field
        from java.util.HashMap import HashMap
        from java.util.Map import Map
        if java_predicate(path, "isEmpty"):
            return
        dot: int = path.find('.')
        if dot > 0:
            name: str = java_substring(path, 0, dot)
            if not (self.has(owner, name)):
                self.set(owner, name, HashMap())
            self.set(self.get(owner, name), java_substring(path, (_jw if (_jw := dot + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), value)
            return
        if java_predicate(type(owner), "isArray") and path[0].isdigit() and value is not self.removed:
            index: int = java_parse_int(path, 10)
            if index >= 0 and index < Array.getLength(owner):
                Array.set(owner, index, GDInstructionVariables.convert(type(owner).getComponentType(), value))
                return
        if isinstance(owner, Map):
            values: Map[str, object] = owner
            if value is self.removed:
                values.remove(path)
            else:
                values.put(path, value)
            return
        field: Field = self.field(owner, path)
        if field is None and value is not self.removed and isinstance(owner, GDVariableNames) and (owner).setVariableByName(path, value):
            return
        if field is not None and value is not self.removed and not (Modifier.isFinal(field.getModifiers())) and (not (java_predicate(field.getType(), "isPrimitive")) or not (isinstance(value, str))) and (not (java_predicate(type(value), "isArray")) or field.getType().isAssignableFrom(type(value))):
            field.set(owner, GDInstructionVariables.convert(field.getType(), value))
            if self.dynamic.containsKey(owner):
                self.dynamic.get(owner).remove(path)
        else:
            self.putDynamic(owner, path, value)
    

    def putDynamic(self, owner: object, path: str, value: object) -> None:
        from java.util.HashMap import HashMap
        if not (self.dynamic.containsKey(owner)):
            self.dynamic.put(owner, HashMap())
        self.dynamic.get(owner).put(path, value)
    

    # throws Exception
    def appendAll(self, owner: object, source: str, name: str) -> None:
        array: object = self.get(owner, source)
        target: object = self.get(owner, name)
        if (type(array) is list) and (type(target) is list):
            rows: list[list[str]] = array
            previous: list[list[str]] = target
            joined: list[list[str]] = [None] * (((((len(previous) + len(rows)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            __import__("java.lang.System", fromlist=["System"]).System.arraycopy(previous, 0, joined, 0, len(previous))
            for index in range(0, len(rows)):
                joined.__setitem__(len(previous) + index, Arrays.copyOf(rows[index], len(rows[index])))
            self.set(owner, name, joined)
            return
        start: int = Array.getLength(target)
        size: int = Array.getLength(array)
        result: object = Array.newInstance(type(target).getComponentType(), (_jw if (_jw := start + size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        __import__("java.lang.System", fromlist=["System"]).System.arraycopy(target, 0, result, 0, start)
        for i in range(0, size):
            value: object = Array.get(array, i)
            if (type(value) is list):
                Array.set(result, (_jw if (_jw := start + i) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), Arrays.copyOf(value, len((value))))
            else:
                Array.set(result, (_jw if (_jw := start + i) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), value)
        self.set(owner, name, result)
    

    # throws Exception
    def reorder(self, owner: object, name: str, shuffle: bool) -> None:
        array: object = self.get(owner, name)
        for i in range(Array.getLength(array) - 1, 0, -1):
            if shuffle:
                pick: int = java_d2i((random.random() * float(((_jw if (_jw := i + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))
                value: object = Array.get(array, i)
                Array.set(array, i, Array.get(array, pick))
                Array.set(array, pick, value)
            else:
                minimum: int = i
                for j in range(0, i):
                    if float(str(Array.get(array, j))) < float(str(Array.get(array, minimum))):
                        minimum = j
                value: object = Array.get(array, i)
                Array.set(array, i, Array.get(array, minimum))
                Array.set(array, minimum, value)
    

    # throws Exception
    def pushString(self, owner: object, path: str, value: str) -> None:
        current: object = self.get(owner, path)
        size: int = (Array.getLength(current) if current is not None and java_predicate(type(current), "isArray") else 0)
        result: list[str] = [None] * (((((size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        for index in range(0, size):
            result[index] = java_str(Array.get(current, index))
        result[size] = value
        self.set(owner, path, result)
    

    # throws Exception
    def removeChild(self, owner: object, path: str, child: str) -> None:
        if self.has(owner, path):
            self.set(self.get(owner, path), child, self.removed)
    

    # throws Exception
    def childKeys(self, owner: object, path: str) -> list[str]:
        from java.lang.reflect.Field import Field
        from java.util.ArrayList import ArrayList
        from java.util.Map import Map
        from org.allbinary.util.BasicArrayList import BasicArrayList
        if not (self.has(owner, path)):
            return [None] * (0)
        value: object = self.get(owner, path)
        if isinstance(value, Map):
            names: ArrayList[str] = ArrayList()
            for key in (value).keySet():
                names.add(java_str(key))
            return names.toArray([None] * (0))
        if java_predicate(type(value), "isArray") or isinstance(value, ArrayList) or isinstance(value, BasicArrayList):
            indices: list[str] = [None] * (self.count(owner, path))
            for index in range(0, len(indices)):
                indices[index] = java_str(index)
            return indices
        if isinstance(value, str) or isinstance(value, bool) or isinstance(value, Number):
            return [None] * (0)
        names: ArrayList[str] = ArrayList()
        for field in type(value).getFields():
            if not (Modifier.isStatic(field.getModifiers())):
                names.add(field.getName())
        return self.structureKeys(value, names.toArray([None] * (0)))
    

    # throws Exception
    def structureKeys(self, structure: object, declared: list[str]) -> list[str]:
        from java.util.ArrayList import ArrayList
        names: ArrayList[str] = ArrayList()
        for name in declared:
            if self.has(structure, name):
                names.add(name)
        if self.dynamic.containsKey(structure):
            for name in self.dynamic.get(structure).keySet():
                if not (names.contains(name)) and self.has(structure, name):
                    names.add(name)
        return names.toArray([None] * (0))
    

    # throws Exception
    def count(self, owner: object, name: str) -> int:
        from java.lang.reflect.Field import Field
        from java.util.ArrayList import ArrayList
        from java.util.Map import Map
        from org.allbinary.util.BasicArrayList import BasicArrayList
        if not (self.has(owner, name)):
            return 0
        value: object = self.get(owner, name)
        if java_predicate(type(value), "isArray"):
            return Array.getLength(value)
        if isinstance(value, Map):
            return (value).size()
        if isinstance(value, ArrayList):
            return (value).size()
        if isinstance(value, BasicArrayList):
            return (value).size()
        if isinstance(value, Number) or isinstance(value, str) or isinstance(value, bool):
            return 0
        count: int = 0
        for field in type(value).getDeclaredFields():
            if Modifier.isPublic(field.getModifiers()) and not (Modifier.isStatic(field.getModifiers())) and self.has(value, field.getName()):
                count = count + 1 if count != 2147483647 else -2147483648
        return count
    

    # throws Exception
    def removeAt(self, owner: object, path: str, index: int) -> None:
        from java.util.ArrayList import ArrayList
        from org.allbinary.util.BasicArrayList import BasicArrayList
        if not (self.has(owner, path)):
            return
        current: object = self.get(owner, path)
        if not (java_predicate(type(current), "isArray")) and not (isinstance(current, BasicArrayList)) and not (isinstance(current, ArrayList)):
            return
        size: int = self.count(owner, path)
        position: int = (max(0, (_jw if (_jw := size + index) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) if index < 0 else index)
        if position >= size:
            return
        if isinstance(current, ArrayList):
            (current).remove(position)
            return
        self.resize(owner, path, position, 0.0, False)
    

    # throws Exception
    def resize(self, owner: object, name: str, index: int, number: float, push: bool) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        if not (self.has(owner, name)):
            if push:
                self.set(owner, name, [number])
            return
        array: object = self.get(owner, name)
        size: int = self.count(owner, name)
        if not (push) and (index < 0 or index >= size):
            return
        if isinstance(array, BasicArrayList):
            list_: BasicArrayList = array
            if push:
                list_.add(float(number))
            else:
                list_.remove(index)
            return
        type_: type = type(array).getComponentType()
        if type_ is None:
            raise ValueError("Expected array " + (name if name is not None else "null"))
        result: object = Array.newInstance(type_, ((_jw if (_jw := size + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if push else (_jw if (_jw := size - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if push:
            __import__("java.lang.System", fromlist=["System"]).System.arraycopy(array, 0, result, 0, size)
            Array.set(result, size, GDInstructionVariables.convert(type_, number))
        else:
            __import__("java.lang.System", fromlist=["System"]).System.arraycopy(array, 0, result, 0, index)
            __import__("java.lang.System", fromlist=["System"]).System.arraycopy(array, (_jw if (_jw := index + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), result, index, (_jw if (_jw := size - index - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        self.set(owner, name, result)
    

    # throws Exception
    def collect(self, owner: object, anyType: str, layers: ArrayList[GDGameLayer]) -> None:
        from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        list_: str = (anyType if anyType is not None else "null") + "GDGameLayerList"
        if self.has(owner, list_):
            self.collectList(self.get(owner, list_), layers)
        elif self.has(owner, (list_ if list_ is not None else "null") + "OfList"):
            self.collectList(self.get(owner, (list_ if list_ is not None else "null") + "OfList"), layers)
        elif isinstance(owner, GDSceneGlobals):
            state: GDInstructionState = (owner).instructions
            if state.layerListMap.containsKey(anyType):
                self.collectList(state.layerListMap.get(anyType), layers)
    

    def collectList(self, list_: BasicArrayList, layers: ArrayList[GDGameLayer]) -> None:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        index = 0
        while index < list_.size():
            element: object = list_.get(index)
            if isinstance(element, GDGameLayer):
                layers.add(element)
            elif isinstance(element, BasicArrayList):
                self.collectList(element, layers)
            index += 1
# from java.lang.reflect.Array import Array
# from java.lang.reflect.Field import Field
# from java.lang.reflect.Modifier import Modifier
# from java.util.ArrayList import ArrayList
# from java.util.Arrays import Arrays
# from java.util.HashMap import HashMap
# from java.util.Map import Map
# from java.util.WeakHashMap import WeakHashMap
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.util.BasicArrayList import BasicArrayList


