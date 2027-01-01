# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDInstructionVariables
extends JObject

const jinterfaces_GDInstructionVariables = " "
const jclassname_GDInstructionVariables = "org.allbinary.game.canvas.GDInstructionVariables"
var dynamic_pGDInstructionVariables = null
var fields_pGDInstructionVariables = null
var removed_pGDInstructionVariables = null

func jfields_GDInstructionVariables():
    self.dynamic_pGDInstructionVariables = WeakHashMap.new().jinit_WeakHashMap_0()
    self.fields_pGDInstructionVariables = HashMap.new().jinit_HashMap_0()
    self.removed_pGDInstructionVariables = JObject.new().jinit_JObject_0()
    return self

func jinit_GDInstructionVariables_0():
    super.jinit_JObject_0()
    self.jfields_GDInstructionVariables()
    return self

func reset_0():
    self.dynamic_pGDInstructionVariables.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func field_2(owner, key):
    var type = J.d_getClass_0(owner)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if ((not self.fields_pGDInstructionVariables.containsKey_1(type))) and not (jexc_pending[0] and JThrowable.pending != null):
        var names = HashMap.new().jinit_HashMap_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        for field in J.jiterable(type.getFields_0()):
            var jcN116378 = field.getModifiers_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if ((not Modifier.isStatic_1(jcN116378))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN116437 = field.getName_0()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var previous = names.get_1(jcN116437)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if (((previous == null) or previous.getDeclaringClass_0().isAssignableFrom_1(field.getDeclaringClass_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN116567 = field.getName_0()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    names.put_2(jcN116567, field)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.fields_pGDInstructionVariables.put_2(type, names)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN116705 = J.s_isEmpty_0(key)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (((not jcN116705) and Character.isDigit_1(J.s_charAt_1(key, 0)))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN116780 = self.fields_pGDInstructionVariables.get_1(type)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return jcN116780.get_1((J.jstrs("_") + J.jstrs(key)))
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN116845 = self.fields_pGDInstructionVariables.get_1(type)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return jcN116845.get_1(key)

func get_2(owner, path):
    if ((owner == null) or J.jsame(owner, self.removed_pGDInstructionVariables)):
        return self.removed_pGDInstructionVariables
    var dot = J.s_indexOf_1(path, 46)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (dot > 0):
        var jcN117157 = J.s_substring_2(path, 0, dot)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN117137 = get_2(owner, jcN117157)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN117190 = J.s_substring_1(path, (((int(dot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return get_2(jcN117137, jcN117190)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN117250 = J.d_getClass_0(owner)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN117243 = jcN117250.isArray_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (((jcN117243 and (not J.s_isEmpty_0(path))) and Character.isDigit_1(J.s_charAt_1(path, 0)))) and not (jexc_pending[0] and JThrowable.pending != null):
        var index = Integer.parseInt_1(path)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if (((index >= 0) and (index < JArray.getLength_1(owner)))) and not (jexc_pending[0] and JThrowable.pending != null):
            return JArray.get_2(owner, index)
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (((((J.jinstanceof(owner, "ArrayList") or J.jinstanceof(owner, "BasicArrayList"))) and (not J.s_isEmpty_0(path))) and Character.isDigit_1(J.s_charAt_1(path, 0)))) and not (jexc_pending[0] and JThrowable.pending != null):
        var index = Integer.parseInt_1(path)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if J.jinstanceof(owner, "ArrayList"):
            var list = owner
            var jcN117808 = list.size_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            return (list.get_1(index) if (index < jcN117808) else self.removed_pGDInstructionVariables)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var list = owner
        var jcN117940 = list.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return (list.get_1(index) if (index < jcN117940) else self.removed_pGDInstructionVariables)
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.jinstanceof(owner, "Map"):
        return (owner).get_1(path)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN118094 = self.dynamic_pGDInstructionVariables.containsKey_1(owner)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if ((jcN118094 and self.dynamic_pGDInstructionVariables.get_1(owner).containsKey_1(path))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN118189 = self.dynamic_pGDInstructionVariables.get_1(owner)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return jcN118189.get_1(path)
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var field = field_2(owner, path)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (field == null):
        if J.jinstanceof(owner, "GDVariableNames"):
            var value = (owner).getVariableByName_1(path)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if (not J.jsame(value, GDVariableNameUtil.getInstance_0().NOT_FOUND)) and not (jexc_pending[0] and JThrowable.pending != null):
                return value
            elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return self.removed_pGDInstructionVariables
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return field.get_1(owner)

func has_2(owner, path):
    if ((J.s_indexOf_1(path, 46) > 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        var dot = J.s_indexOf_1(path, 46)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN118745 = J.s_substring_2(path, 0, dot)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN118725 = has_2(owner, jcN118745)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (jcN118725 and has_2(get_2(owner, J.s_substring_2(path, 0, dot)), J.s_substring_1(path, (((int(dot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var value = get_2(owner, path)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (not J.jsame(value, self.removed_pGDInstructionVariables) and (value != null))

static func convert_2(type, value):
    if J.jsame(type, J.jclassof("String")):
        return J.d_toString_0(value)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.jinstanceof(value, "Number"):
        var number = value
        if J.jsame(type, Integer.TYPE):
            return J.d_intValue_0(number)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if J.jsame(type, Long.TYPE):
            return J.d_longValue_0(number)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if J.jsame(type, Float.TYPE):
            return J.d_floatValue_0(number)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if J.jsame(type, Double.TYPE):
            return J.d_doubleValue_0(number)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if J.jsame(type, Short.TYPE):
            return J.d_shortValue_0(number)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return value

func set_3(owner, path, value):
    if J.s_isEmpty_0(path):
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var dot = J.s_indexOf_1(path, 46)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (dot > 0):
        var name = J.s_substring_2(path, 0, dot)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not has_2(owner, name))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN119871 = HashMap.new().jinit_HashMap_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            set_3(owner, name, jcN119871)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN119923 = get_2(owner, name)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN119953 = J.s_substring_1(path, (((int(dot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        set_3(jcN119923, jcN119953, value)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN120024 = J.d_getClass_0(owner)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN120017 = jcN120024.isArray_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((jcN120017 and Character.isDigit_1(J.s_charAt_1(path, 0))) and not J.jsame(value, self.removed_pGDInstructionVariables))) and not (jexc_pending[0] and JThrowable.pending != null):
        var index = Integer.parseInt_1(path)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (((index >= 0) and (index < JArray.getLength_1(owner)))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN120301 = J.d_getClass_0(owner)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN120294 = jcN120301.getComponentType_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN120277 = GDInstructionVariables.convert_2(jcN120294, value)
            if jexc_pending[0] and JThrowable.pending != null: return
            JArray.set_3(owner, index, jcN120277)
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.jinstanceof(owner, "Map"):
        var values = owner
        if J.jsame(value, self.removed_pGDInstructionVariables):
            values.remove_1(path)
            if jexc_pending[0] and JThrowable.pending != null: return
        else:
            values.put_2(path, value)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var field = field_2(owner, path)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((((field == null) and not J.jsame(value, self.removed_pGDInstructionVariables)) and J.jinstanceof(owner, "GDVariableNames")) and (owner).setVariableByName_2(path, value))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((((field != null) and not J.jsame(value, self.removed_pGDInstructionVariables)) and (not Modifier.isFinal_1(field.getModifiers_0()))) and (((not field.getType_0().isPrimitive_0()) or (not ((value is String)))))) and (((not J.d_getClass_0(value).isArray_0()) or field.getType_0().isAssignableFrom_1(J.d_getClass_0(value)))))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN121132 = field.getType_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN121115 = GDInstructionVariables.convert_2(jcN121132, value)
        if jexc_pending[0] and JThrowable.pending != null: return
        field.set_2(owner, jcN121115)
        if jexc_pending[0] and JThrowable.pending != null: return
        if self.dynamic_pGDInstructionVariables.containsKey_1(owner):
            var jcN121209 = self.dynamic_pGDInstructionVariables.get_1(owner)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN121209.remove_1(path)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    else:
        putDynamic_3(owner, path, value)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func putDynamic_3(owner, path, value):
    if ((not self.dynamic_pGDInstructionVariables.containsKey_1(owner))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN121451 = HashMap.new().jinit_HashMap_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.dynamic_pGDInstructionVariables.put_2(owner, jcN121451)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN121498 = self.dynamic_pGDInstructionVariables.get_1(owner)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN121498.put_2(path, value)
    if jexc_pending[0] and JThrowable.pending != null: return

func appendAll_3(owner, source, name):
    var array = get_2(owner, source)
    if jexc_pending[0] and JThrowable.pending != null: return
    var target = get_2(owner, name)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((typeof(array) >= TYPE_ARRAY) and (typeof(target) >= TYPE_ARRAY)):
        var rows = array
        var previous = target
        var joined = J.jnewarray((((int(J.jlen(previous) + J.jlen(rows)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), null)
        System.arraycopy_5(previous, 0, joined, 0, J.jlen(previous))
        if jexc_pending[0] and JThrowable.pending != null: return
        if true:
            var index = 0
            while ((index < J.jlen(rows))):
                var jrN122179 = J.jlen(previous)
                var jcN122213 = Arrays.copyOf_2(rows[index], J.jlen(rows[index]))
                if jexc_pending[0] and JThrowable.pending != null: return
                joined[(((int(jrN122179 + index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = jcN122213
                if jexc_pending[0] and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        set_3(owner, name, joined)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var start = JArray.getLength_1(target)
    if jexc_pending[0] and JThrowable.pending != null: return
    var size = JArray.getLength_1(array)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN122560 = J.d_getClass_0(target)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN122553 = jcN122560.getComponentType_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var result = JArray.newInstance_2(jcN122553, (((int(start + size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    System.arraycopy_5(target, 0, result, 0, start)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < size)):
            var value = JArray.get_2(array, i)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (typeof(value) >= TYPE_ARRAY):
                var jcN122897 = Arrays.copyOf_2(value, J.jlen((value)))
                if jexc_pending[0] and JThrowable.pending != null: return
                JArray.set_3(result, (((int(start + i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN122897)
                if jexc_pending[0] and JThrowable.pending != null: return
            else:
                JArray.set_3(result, (((int(start + i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), value)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    set_3(owner, name, result)
    if jexc_pending[0] and JThrowable.pending != null: return

func reorder_3(owner, name, shuffle):
    var array = get_2(owner, name)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = (JArray.getLength_1(array) - 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        while ((i > 0)):
            if shuffle:
                var pick = J.jd2i(((Math.random_0() * float(((((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))))
                if jexc_pending[0] and JThrowable.pending != null: return
                var value = JArray.get_2(array, i)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN123940 = JArray.get_2(array, pick)
                if jexc_pending[0] and JThrowable.pending != null: return
                JArray.set_3(array, i, jcN123940)
                if jexc_pending[0] and JThrowable.pending != null: return
                JArray.set_3(array, pick, value)
                if jexc_pending[0] and JThrowable.pending != null: return
            else:
                var minimum = i
                if true:
                    var j = 0
                    while ((j < i)):
                        var jcN123354 = JArray.get_2(array, j)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var jcN123347 = J.d_toString_0(jcN123354)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var jcN123330 = Double.parseDouble_1(jcN123347)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var jcN123416 = JArray.get_2(array, minimum)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var jcN123409 = J.d_toString_0(jcN123416)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        if ((jcN123330 < Double.parseDouble_1(jcN123409))) and not (jexc_pending[0] and JThrowable.pending != null):
                            minimum = j
                        elif jexc_pending[0] and JThrowable.pending != null: return
                        if jexc_pending[0] and JThrowable.pending != null: return
                        j = J.jint(j + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
                var value = JArray.get_2(array, i)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN123659 = JArray.get_2(array, minimum)
                if jexc_pending[0] and JThrowable.pending != null: return
                JArray.set_3(array, i, jcN123659)
                if jexc_pending[0] and JThrowable.pending != null: return
                JArray.set_3(array, minimum, value)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i - 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func pushString_3(owner, path, value):
    var current = get_2(owner, path)
    if jexc_pending[0] and JThrowable.pending != null: return
    var size = (JArray.getLength_1(current) if ((current != null) and J.d_getClass_0(current).isArray_0()) else 0)
    if jexc_pending[0] and JThrowable.pending != null: return
    var result = J.jnewarray((((int(size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), null)
    if true:
        var index = 0
        while ((index < size)):
            var jcN124523 = JArray.get_2(current, index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN124506 = J.jstr(jcN124523)
            if jexc_pending[0] and JThrowable.pending != null: return
            result[index] = jcN124506
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    result[size] = value
    set_3(owner, path, result)
    if jexc_pending[0] and JThrowable.pending != null: return

func removeChild_3(owner, path, child):
    if has_2(owner, path):
        var jcN124864 = get_2(owner, path)
        if jexc_pending[0] and JThrowable.pending != null: return
        set_3(jcN124864, child, self.removed_pGDInstructionVariables)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func childKeys_2(owner, path):
    if ((not has_2(owner, path))) and not (jexc_pending[0] and JThrowable.pending != null):
        return J.jnewarray(0, null)
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var value = get_2(owner, path)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.jinstanceof(value, "Map"):
        var names = ArrayList.new().jinit_ArrayList_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        for key in J.jiterable((value).keySet_0()):
            var jcN125275 = J.jstr(key)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            names.add_1(jcN125275)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return names.toArray_1(J.jnewarray(0, null))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN125446 = J.d_getClass_0(value)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (((jcN125446.isArray_0() or J.jinstanceof(value, "ArrayList")) or J.jinstanceof(value, "BasicArrayList"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var indices = J.jnewarray(count_2(owner, path), null)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while ((index < J.jlen(indices))):
                var jcN125633 = Integer.toString_1(index)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                indices[index] = jcN125633
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return indices
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (((value is String) or J.jinstanceof(value, "Boolean")) or J.jinstanceof(value, "Number")):
        return J.jnewarray(0, null)
    var names = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN126025 = J.d_getClass_0(value)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    for field in J.jiterable(jcN126025.getFields_0()):
        var jcN125950 = field.getModifiers_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if ((not Modifier.isStatic_1(jcN125950))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN125994 = field.getName_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            names.add_1(jcN125994)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN126096 = names.toArray_1(J.jnewarray(0, null))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return structureKeys_2(value, jcN126096)

func structureKeys_2(structure, declared):
    var names = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    for name in J.jiterable(declared):
        if has_2(structure, name):
            names.add_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if self.dynamic_pGDInstructionVariables.containsKey_1(structure):
        var jcN126575 = self.dynamic_pGDInstructionVariables.get_1(structure)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        for name in J.jiterable(jcN126575.keySet_0()):
            var jcN126468 = names.contains_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if (((not jcN126468) and has_2(structure, name))) and not (jexc_pending[0] and JThrowable.pending != null):
                names.add_1(name)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return names.toArray_1(J.jnewarray(0, null))

func count_2(owner, name):
    if ((not has_2(owner, name))) and not (jexc_pending[0] and JThrowable.pending != null):
        return 0
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var value = get_2(owner, name)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN126909 = J.d_getClass_0(value)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if (jcN126909.isArray_0()) and not (jexc_pending[0] and JThrowable.pending != null):
        return JArray.getLength_1(value)
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if J.jinstanceof(value, "Map"):
        return (value).size_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if J.jinstanceof(value, "ArrayList"):
        return (value).size_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if J.jinstanceof(value, "BasicArrayList"):
        return (value).size_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if ((J.jinstanceof(value, "Number") or (value is String)) or J.jinstanceof(value, "Boolean")):
        return 0
    var count = 0
    var jcN127465 = J.d_getClass_0(value)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    for field in J.jiterable(jcN127465.getDeclaredFields_0()):
        var jcN127333 = field.getModifiers_0()
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN127316 = Modifier.isPublic_1(jcN127333)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        if (((jcN127316 and (not Modifier.isStatic_1(field.getModifiers_0()))) and has_2(value, field.getName_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
            count = J.jint(count + 1)
        elif jexc_pending[0] and JThrowable.pending != null: return 0
        if jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return count

func removeAt_3(owner, path, index):
    if ((not has_2(owner, path))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var current = get_2(owner, path)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN127741 = J.d_getClass_0(current)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((not jcN127741.isArray_0()) and (not (J.jinstanceof(current, "BasicArrayList")))) and (not (J.jinstanceof(current, "ArrayList"))))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var size = count_2(owner, path)
    if jexc_pending[0] and JThrowable.pending != null: return
    var position = (Math.max_2(0, (((int(size + index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) if (index < 0) else index)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (position >= size):
        return
    if J.jinstanceof(current, "ArrayList"):
        (current).remove_1(position)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    resize_5(owner, path, position, 0.0, false)
    if jexc_pending[0] and JThrowable.pending != null: return

func resize_5(owner, name, index, number, push):
    if ((not has_2(owner, name))) and not (jexc_pending[0] and JThrowable.pending != null):
        if push:
            set_3(owner, name, [number])
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var array = get_2(owner, name)
    if jexc_pending[0] and JThrowable.pending != null: return
    var size = count_2(owner, name)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not push) and (((index < 0) or (index >= size)))):
        return
    if J.jinstanceof(array, "BasicArrayList"):
        var list = array
        if push:
            var jcN128755 = Double.valueOf_1(number)
            if jexc_pending[0] and JThrowable.pending != null: return
            list.add_1(jcN128755)
            if jexc_pending[0] and JThrowable.pending != null: return
        else:
            list.remove_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN128819 = J.d_getClass_0(array)
    if jexc_pending[0] and JThrowable.pending != null: return
    var type = jcN128819.getComponentType_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (type == null):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Expected array ") + J.jstrs(name))))
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var result = JArray.newInstance_2(type, ((((int(size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if push else (((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if jexc_pending[0] and JThrowable.pending != null: return
    if push:
        System.arraycopy_5(array, 0, result, 0, size)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN129291 = GDInstructionVariables.convert_2(type, number)
        if jexc_pending[0] and JThrowable.pending != null: return
        JArray.set_3(result, size, jcN129291)
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        System.arraycopy_5(array, 0, result, 0, index)
        if jexc_pending[0] and JThrowable.pending != null: return
        System.arraycopy_5(array, (((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), result, index, (((int((((int(size - index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    set_3(owner, name, result)
    if jexc_pending[0] and JThrowable.pending != null: return

func collect_3(owner, anyType, layers):
    var list = (J.jstrs(anyType) + J.jstrs("GDGameLayerList"))
    if has_2(owner, list):
        var jcN129956 = get_2(owner, list)
        if jexc_pending[0] and JThrowable.pending != null: return
        collectList_2(jcN129956, layers)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif has_2(owner, (J.jstrs(list) + J.jstrs("OfList"))):
        var jcN129871 = get_2(owner, (J.jstrs(list) + J.jstrs("OfList")))
        if jexc_pending[0] and JThrowable.pending != null: return
        collectList_2(jcN129871, layers)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif J.jinstanceof(owner, "GDSceneGlobals"):
        var state = (owner).instructions
        if state.layerListMap.containsKey_1(anyType):
            var jcN129796 = state.layerListMap.get_1(anyType)
            if jexc_pending[0] and JThrowable.pending != null: return
            collectList_2(jcN129796, layers)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func collectList_2(list, layers):
    if true:
        var index = 0
        while ((index < list.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var element = list.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            if J.jinstanceof(element, "GDGameLayer"):
                layers.add_1(element)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif J.jinstanceof(element, "BasicArrayList"):
                collectList_2(element, layers)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

