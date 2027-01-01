# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDExtensionExpression
extends GDNode

const jinterfaces_GDExtensionExpression = " "
const jclassname_GDExtensionExpression = "org.allbinary.game.canvas.GDExtensionExpression"
var game_pGDExtensionExpression = null
var registry_pGDExtensionExpression = null
var names_pGDExtensionExpression = null
var result_pGDExtensionExpression = 0

func jfields_GDExtensionExpression():
    return self

func jinit_GDExtensionExpression_4(id, game, registry, names):
    super.jinit_GDNode_1(id)
    self.jfields_GDExtensionExpression()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.game_pGDExtensionExpression = game
    self.names_pGDExtensionExpression = names
    self.registry_pGDExtensionExpression = registry
    return self

func processExtensionParams_4_ObjectArr_intArr_longArr_floatArr(objects, ints, longs, floats):
    var jcN124649 = GDSceneGlobals.current_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var frame = Frame.new().jinit_Frame_3(jcN124649, self.game_pGDExtensionExpression, self.registry_pGDExtensionExpression)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((objects != null) and (J.jlen(objects) > 0)) and J.jinstanceof(objects[0], "HashMap")):
        for entry in J.jiterable((objects[0]).entrySet_0()):
            if (J.jinstanceof(entry.getValue_0(), "GDGameLayer")) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN124873 = entry.getKey_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN124856 = J.jstr(jcN124873)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN124891 = entry.getValue_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                frame.bind_2(jcN124856, jcN124891)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        var i = 1
        while ((i < J.jlen(self.names_pGDExtensionExpression))):
            if (((objects != null) and (i < J.jlen(objects))) and (objects[i] != null)):
                frame.bind_2(self.names_pGDExtensionExpression[i], objects[i])
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif ((ints != null) and (i < J.jlen(ints))):
                frame.bind_2(self.names_pGDExtensionExpression[i], ints[i])
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    while true:
        if (((objects != null) and (J.jlen(objects) > 0)) and (typeof(objects[0]) >= TYPE_ARRAY)):
            for entry in J.jiterable(objects[0]):
                frame.defaultValue_3(entry[0], entry[1], entry[2])
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        evaluate_1(frame)
        if jexc_pending[0] and JThrowable.pending != null: break
        self.result_pGDExtensionExpression = (frame.returned_pFrame if frame.hasReturn_pFrame else Double.valueOf_1(frame.result_pFrame))
        if jexc_pending[0] and JThrowable.pending != null: break
        return true
        break
    if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var problem = JThrowable.take()
        JThrowable.jraise(IllegalStateException.new().jinit_IllegalStateException_1(problem))
        return false
    if jexc_pending[0] and JThrowable.pending != null: return false

func applyTo_3(caller, layer, defaults):
    var args = J.jnewarray(J.jlen(self.names_pGDExtensionExpression), null)
    args[0] = defaults
    args[1] = layer
    var jcN126157 = caller.p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return
    args[2] = jcN126157
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 3
        while ((i < J.jlen(args))):
            var argument = caller.p_1((((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            if numericParameter_1(i):
                var jcN126378 = caller.n_1((((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN126361 = Double.valueOf_1(jcN126378)
                if jexc_pending[0] and JThrowable.pending != null: return
                args[i] = jcN126361
                if jexc_pending[0] and JThrowable.pending != null: return
            else:
                args[i] = argument
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    processExtensionParams_4_ObjectArr_intArr_longArr_floatArr(args, J.jnewarray(J.jlen(args), 0), J.jnewarray(J.jlen(args), 0), J.jnewarray(J.jlen(args), 0.0))
    if jexc_pending[0] and JThrowable.pending != null: return

func processBehavior_6(scene, params, types, index, picks, factories):
    if typeof(factories) != TYPE_ARRAY: factories = [factories]
    var frame = Frame.new().jinit_Frame_3(scene, self.game_pGDExtensionExpression, self.registry_pGDExtensionExpression)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var layers = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    frame.context = picks
    frame.collect_2(params[0], layers)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        var i = 0
        var jfor2 = true
        while true:
            if jfor2:
                jfor2 = false
            else:
                i = J.jint(i + 1)
            if not (((i < layers.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var layer = layers.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((index >= 0) and (i != index)):
                continue
            if ((((J.jlen(picks) > 0) and (not GDExtensionExpression.contains_2(picks, layer))) and GDExtensionExpression.hasSelection_2(picks, layers))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var args = J.jnewarray(J.jlen(self.names_pGDExtensionExpression), null)
            args[1] = layer
            if true:
                var p = 1
                while (((p < J.jlen(types)) and (p < J.jlen(params)))):
                    var jcN127332 = J.s_equals_1("objectListOrEmptyIfJustDeclared", types[p])
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if ((((jcN127332 or J.s_equals_1("objectList", types[p]))) and (J.jlen(factories) > 0))) and not (jexc_pending[0] and JThrowable.pending != null):
                        args[(((int(p + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = factories[0]
                    elif jexc_pending[0] and JThrowable.pending != null: return false
                    elif J.s_equals_1("expression", types[p]):
                        var jcN127610 = frame.number_1(params[p])
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN127593 = Double.valueOf_1(jcN127610)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        args[(((int(p + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = jcN127593
                        if jexc_pending[0] and JThrowable.pending != null: return false
                    else:
                        var jcN127509 = frame.text_1(params[p])
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        args[(((int(p + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = jcN127509
                        if jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    p = J.jint(p + 1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((((J.jlen(args) == (((int(J.jlen(types) + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) and J.s_equals_1("Value", self.names_pGDExtensionExpression[(((int(J.jlen(self.names_pGDExtensionExpression) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])) and (J.jlen(params) > J.jlen(types)))) and not (jexc_pending[0] and JThrowable.pending != null):
                var valueIndex = (J.jlen(types) if J.s_equals_1("=", params[(((int(J.jlen(types) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) else (((int(J.jlen(types) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return false
                if (valueIndex < J.jlen(params)):
                    var jrN128167 = J.jlen(args)
                    var jcN128197 = frame.number_1(params[valueIndex])
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    args[(((int(jrN128167 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = jcN128197
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            processExtensionParams_4_ObjectArr_intArr_longArr_floatArr(args, J.jnewarray(J.jlen(args), 0), J.jnewarray(J.jlen(args), 0), J.jnewarray(J.jlen(args), 0.0))
            if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true
func processBehavior_5(p0, p1, p2, p3, p4):
    return processBehavior_6(p0, p1, p2, p3, p4, [])
func processBehavior_7(p0, p1, p2, p3, p4, p5, p6):
    return processBehavior_6(p0, p1, p2, p3, p4, [p5, p6])
func processBehavior_8(p0, p1, p2, p3, p4, p5, p6, p7):
    return processBehavior_6(p0, p1, p2, p3, p4, [p5, p6, p7])

static func contains_2(picks, layer):
    for picked in J.jiterable(picks):
        if J.jsame(picked, layer):
            return true
    return false

static func hasSelection_2(picks, layers):
    for picked in J.jiterable(picks):
        if layers.contains_1(picked):
            return true
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func initializeBehavior_3(layers, behavior, defaults):
    var variables = GDSceneGlobals.current_0().instructions.variables
    if jexc_pending[0] and JThrowable.pending != null: return
    var initialized = (J.jstrs((J.jstrs("__behavior.") + J.jstrs(behavior))) + J.jstrs(".__initialized"))
    if true:
        var i = 0
        var jfor4 = true
        while true:
            if jfor4:
                jfor4 = false
            else:
                i = J.jint(i + 1)
            if not (((i < layers.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var layer = layers.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            if variables.has_2(layer.gdObject, initialized):
                continue
            if jexc_pending[0] and JThrowable.pending != null: return
            var parameters = [defaults, layer, behavior]
            processExtensionParams_4_ObjectArr_intArr_longArr_floatArr(parameters, J.jnewarray(3, 0), J.jnewarray(3, 0), J.jnewarray(3, 0.0))
            if jexc_pending[0] and JThrowable.pending != null: return
            variables.set_3(layer.gdObject, initialized, true)
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func stepBehavior_3(layers, behavior, defaults):
    if true:
        var i = 0
        var jfor5 = true
        while true:
            if jfor5:
                jfor5 = false
            else:
                i = J.jint(i + 1)
            if not (((i < layers.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var layer = layers.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN129792 = GDSceneGlobals.current_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((not jcN129792.instructions.enabled_2(layer, behavior))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var parameters = [defaults, layer, behavior]
            processExtensionParams_4_ObjectArr_intArr_longArr_floatArr(parameters, J.jnewarray(3, 0), J.jnewarray(3, 0), J.jnewarray(3, 0.0))
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func operatorGetter_0():
    return ""

func numericParameter_1(position):
    return false

func evaluate_1(frame):
    JThrowable.jraise(UnsupportedOperationException.new().jinit_UnsupportedOperationException_1("Missing expression body"))
    return

func getReturnValue_0():
    return self.result_pGDExtensionExpression
class Frame extends GDInstructionOperands:
    const jinterfaces_Frame = " "
    const jclassname_Frame = "org.allbinary.game.canvas.Frame"
    var groups_pFrame = null
    var factories_pFrame = null
    var iterationCount_pFrame = 0
    var result_pFrame = 0.0
    var returned_pFrame = 0
    var hasReturn_pFrame = false
    var receiverDeleted_pFrame = false
    var registry_pFrame = null
    var extension = ""
    var behaviorType = ""
    var opacity_pFrame = 255
    var outlineOpacity_pFrame = 255
    var outlineWidth_pFrame = 0
    var fillColor_pFrame = "255;255;255"
    var outlineColor_pFrame = "0;0;0"
    
    func jfields_Frame():
        self.groups_pFrame = HashMap.new().jinit_HashMap_0()
        self.factories_pFrame = HashMap.new().jinit_HashMap_0()
        return self
    
    func canContinue_0():
        self.iterationCount_pFrame = J.jint(self.iterationCount_pFrame + 1)
        var jtemp3 = self.iterationCount_pFrame
        if (jtemp3 > 1000000):
            JThrowable.jraise(IllegalStateException.new().jinit_IllegalStateException_1("Extension loop did not finish"))
            return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    
    func repetitions_1(expression):
        var jcN130731 = number_1(expression)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        return Math.max_2(0, J.jd2i(jcN130731))
    
    func indexedPath_1(path):
        var start = J.s_indexOf_1(path, 91)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if (start < 0):
            return path
        var jcN130942 = J.s_substring_2(path, 0, start)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var result = StringBuilder.new().jinit_StringBuilder_1(jcN130942)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        while ((start >= 0)):
            var end = J.s_indexOf_2(path, 93, (((int(start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if (end < 0):
                JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1(path))
                return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var key = J.s_substring_2(path, (((int(start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), end)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if J.s_contains_1(key, "GetArgumentAsString("):
                var jcN131464 = text_1(key)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                result.append_1(J.jcharstr(46)).append_1(jcN131464)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            elif ((self.arguments.get_1(key) is String)) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN131388 = self.arguments.get_1(key)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                result.append_1(J.jcharstr(46)).append_1(jcN131388)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            else:
                var jcN131316 = number_1(key)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                result.append_1(J.jcharstr(46)).append_1(J.jd2i(jcN131316))
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            start = J.s_indexOf_2(path, 91, (((int(end + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            result.append_3(path, (((int(end + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (J.s_length_0(path) if (start < 0) else start))
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return J.d_toString_0(result)
    
    func jinit_Frame_3(scene, game, registry):
        super.jinit_GDInstructionOperands_2(scene, game)
        self.jfields_Frame()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.registry_pFrame = registry
        return self
    
    func bind_2(name, value):
        var layers = ArrayList.new().jinit_ArrayList_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if J.jinstanceof(value, "GDExtensionObjectList"):
            var factory = value
            self.factories_pFrame.put_2(name, factory)
            if jexc_pending[0] and JThrowable.pending != null: return
            bind_2(name, factory.instances)
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        if J.jinstanceof(value, "BasicArrayList"):
            var group = value
            if true:
                var i = 0
                while ((i < group.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN132668 = group.get_1(i)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    layers.add_1(jcN132668)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    i = J.jint(i + 1)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif (typeof(value) >= TYPE_ARRAY):
            for layer in J.jiterable(value):
                if (layer != null):
                    layers.add_1(layer)
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        elif J.jinstanceof(value, "GDGameLayer"):
            layers.add_1(value)
            if jexc_pending[0] and JThrowable.pending != null: return
        else:
            self.arguments.put_2(name, value)
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        self.groups_pFrame.put_2(name, layers)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not layers.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN132878 = layers.get_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return
            select_2(name, jcN132878)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func layers_1(name):
        if ((not self.groups_pFrame.containsKey_1(name))) and not (jexc_pending[0] and JThrowable.pending != null):
            JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("No object argument ") + J.jstrs(name))))
            return J.jnil()
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return self.groups_pFrame.get_1(name)
    
    func snapshot_1(name):
        var jcN133178 = layers_1(name)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return ArrayList.new().jinit_ArrayList_1(jcN133178)
    
    func select_2(name, layer):
        self.arguments.put_2(name, layer)
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func collect_2(name, list):
        if self.groups_pFrame.containsKey_1(name):
            list.clear_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if (J.jinstanceof(self.arguments.get_1(name), "GDGameLayer")) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN133565 = self.arguments.get_1(name)
                if jexc_pending[0] and JThrowable.pending != null: return
                list.add_1(jcN133565)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        else:
            super.collect_2(name, list)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    func collect_2_String_ArrayList(name, list):
        return collect_2(name, list)
    
    func countInstances_2(name, picked):
        if self.groups_pFrame.containsKey_1(name):
            var jcN133763 = self.groups_pFrame.get_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            return jcN133763.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return 0
        return super.countInstances_2(name, picked)
    func countInstances_2_String_boolean(name, picked):
        return countInstances_2(name, picked)
    
    func childKeys_1(source):
        var keys = ArrayList.new().jinit_ArrayList_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var container = self.variables.get_2(self.scene, source)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if J.jinstanceof(container, "Map"):
            for key in J.jiterable((container).keySet_0()):
                var jcN134288 = J.jstr(key)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                keys.add_1(jcN134288)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        elif (J.d_getClass_0(container).isArray_0()) and not (jexc_pending[0] and JThrowable.pending != null):
            if true:
                var i = 0
                while ((i < JArray.getLength_1(container))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN134137 = Integer.toString_1(i)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    keys.add_1(jcN134137)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    i = J.jint(i + 1)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return keys
    
    func bindChild_4(source, key, keyName, valueName):
        var container = self.variables.get_2(self.scene, source)
        if jexc_pending[0] and JThrowable.pending != null: return
        var child = ((container).get_1(key) if J.jinstanceof(container, "Map") else JArray.get_2(container, Integer.parseInt_1(key)))
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not J.s_isEmpty_0(keyName))) and not (jexc_pending[0] and JThrowable.pending != null):
            self.arguments.put_2(keyName, key)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not J.s_isEmpty_0(valueName))) and not (jexc_pending[0] and JThrowable.pending != null):
            self.arguments.put_2(valueName, child)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func animateClones_0():
        var source = target_1("Object")
        if jexc_pending[0] and JThrowable.pending != null: return
        if source.isDestroyed_0():
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        var shadows = self.state.shadows.get_1(source)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (shadows == null):
            shadows = GDShadowClones.new().jinit_GDShadowClones_1(source)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.shadows.put_2(source, shadows)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135303 = self.factories_pFrame.get_1("Clone")
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135332 = number_1("ClonesCount")
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135358 = number_1("FramesGap")
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135381 = number_1("OpacityStart")
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135399 = number_1("OpacityEnd")
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135417 = number_1("ScaleEnd")
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135460 = behaviorField_1("MatchScaleX")
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135435 = J.d_equals_1(true, jcN135460)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135505 = behaviorField_1("MatchScaleY")
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135480 = J.d_equals_1(true, jcN135505)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135550 = behaviorField_1("MatchAngle")
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135525 = J.d_equals_1(true, jcN135550)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135595 = behaviorField_1("MatchAnimation")
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135570 = J.d_equals_1(true, jcN135595)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135640 = behaviorField_1("MatchAnimationFrame")
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135615 = J.d_equals_1(true, jcN135640)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135685 = behaviorField_1("MatchHorizontalFlip")
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135660 = J.d_equals_1(true, jcN135685)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135730 = behaviorField_1("MatchVerticalFlip")
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN135705 = J.d_equals_1(true, jcN135730)
        if jexc_pending[0] and JThrowable.pending != null: return
        shadows.animate_14(self.state, jcN135303, J.jd2i(jcN135332), J.jd2i(jcN135358), jcN135381, jcN135399, jcN135417, jcN135435, jcN135480, jcN135525, jcN135570, jcN135615, jcN135660, jcN135705)
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func snapPointyGrid_0():
        var width = number_1("CellWidth")
        if jexc_pending[0] and JThrowable.pending != null: return
        var height = number_1("CellHeight")
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((width <= 0.0) or (height <= 0.0)):
            return
        var offsetX = number_1("OffsetX")
        if jexc_pending[0] and JThrowable.pending != null: return
        var offsetY = number_1("OffsetY")
        if jexc_pending[0] and JThrowable.pending != null: return
        for layer in J.jiterable(layers_1("Object")):
            var jcN136075 = layer.gdObject.Y_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var z = (float((((float(jcN136075) - offsetY)) * 4.0)) / ((3.0 * height)))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN136185 = layer.gdObject.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var x = ((float(((float(jcN136185) - offsetX))) / width) - (0.5 * z))
            if jexc_pending[0] and JThrowable.pending != null: return
            var y = ((-x) - z)
            var column = Math.floor_1((x + 0.5))
            if jexc_pending[0] and JThrowable.pending != null: return
            var row = Math.floor_1((z + 0.5))
            if jexc_pending[0] and JThrowable.pending != null: return
            var diagonal = Math.floor_1((y + 0.5))
            if jexc_pending[0] and JThrowable.pending != null: return
            var dx = Math.abs_1((column - x))
            if jexc_pending[0] and JThrowable.pending != null: return
            var dy = Math.abs_1((diagonal - y))
            if jexc_pending[0] and JThrowable.pending != null: return
            var dz = Math.abs_1((row - z))
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((dx > dy) and (dx > dz)):
                column = ((-diagonal) - row)
            elif (dy <= dz):
                row = ((-column) - diagonal)
            var px = J.jd2i(Math.round_1(((((column + (row * 0.5))) * width) + offsetX)))
            if jexc_pending[0] and JThrowable.pending != null: return
            var py = J.jd2i(Math.round_1((((row * 0.75) * height) + offsetY)))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN137137 = layer.getZP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setPosition_3(px, py, jcN137137)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.updateGDObject_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func setNoiseFrequency_0():
        var name = (J.jstrs((J.jstrs(self.extension) + J.jstrs("/"))) + J.jstr(self.arguments.get_1("Name")))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN137428 = self.arguments.get_1("Frequency")
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN137411 = J.jstr(jcN137428)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN137394 = Double.parseDouble_1(jcN137411)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.state.noiseFrequencies.put_2(name, jcN137394)
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func readNoiseFrequency_0():
        var name = (J.jstrs((J.jstrs(self.extension) + J.jstrs("/"))) + J.jstr(self.arguments.get_1("Name")))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN137589 = self.state.noiseFrequencies.getOrDefault_2(name, 0.0)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.result_pFrame = jcN137589
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func assign_3(path, op, source):
        var jcN137684 = indexedPath_1(path)
        if jexc_pending[0] and JThrowable.pending != null: return
        assign_4(self.scene, jcN137684, op, source)
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func assign_4(owner, path, op, source):
        var right = number_1(source)
        if jexc_pending[0] and JThrowable.pending != null: return
        if J.s_equals_1("=", op):
            self.variables.set_3(owner, path, right)
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN137996 = self.variables.has_2(owner, path)
        if jexc_pending[0] and JThrowable.pending != null: return
        var left = (J.d_doubleValue_0((self.variables.get_2(owner, path))) if jcN137996 else float(0))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jsw0 = op
        var jfall0 = false
        while true:
            if jfall0 or jsw0 == "+":
                jfall0 = true
                self.variables.set_3(owner, path, (left + right))
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jfall0 or jsw0 == "-":
                jfall0 = true
                self.variables.set_3(owner, path, (left - right))
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jfall0 or jsw0 == "*":
                jfall0 = true
                self.variables.set_3(owner, path, (left * right))
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jfall0 or jsw0 == "/":
                jfall0 = true
                var jcN138425 = (float(left) / right)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.variables.set_3(owner, path, jcN138425)
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jfall0 or not (jsw0 in ["+", "-", "*", "/"]):
                jfall0 = true
                JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Assignment ") + J.jstrs(op))))
                return
            break
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func firstStep_1(event):
        var layer = target_1("Object")
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN138735 = self.arguments.get_1("Behavior")
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN138718 = J.jstr(jcN138735)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var key = propertyPath_2(jcN138718, (J.jstrs("firstStep") + J.jstrs(event)))
        if jexc_pending[0] and JThrowable.pending != null: return false
        if self.variables.has_2(layer.gdObject, key):
            return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.variables.set_3(layer.gdObject, key, true)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    
    func timerSeconds_1(params):
        var jrN139036 = params[0]
        var jcN139024 = target_1(jrN139036)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN139054 = text_1(params[1])
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return self.state.objectSeconds_2(jcN139024, jcN139054)
    
    func dispatch_2(type, parameters):
        var jcN139198 = J.s_replace_2(type, "::", "__")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var function = jouter.game_pGDExtensionExpression.extensionNode_2((J.jstrs(jcN139198) + J.jstrs("GDNode")), self.registry_pFrame)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var callerSlot = (((J.jinstanceof(function, "GDExtensionExpression") and (J.s_indexOf_1(type, "::") == J.s_lastIndexOf_1(type, "::"))) and (J.jlen(parameters) > J.jlen((function).names))) and J.jinstanceof(self.arguments.get_1(parameters[0]), "GDGameLayer"))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var start = (1 if ((J.jlen(parameters) > 0) and ((J.s_isEmpty_0(parameters[0]) or callerSlot))) else 0)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var args = J.jnewarray((((int(J.jlen(parameters) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), null)
        if true:
            var i = start
            while ((i < J.jlen(parameters))):
                var token = parameters[i]
                var dot = J.s_indexOf_1(token, 46)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if self.factories_pFrame.containsKey_1(token):
                    var jcN140676 = self.factories_pFrame.get_1(token)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    args[(((int((((int(i - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = jcN140676
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                elif (((dot > 0) and J.jinstanceof(self.arguments.get_1(J.s_substring_2(token, 0, dot)), "Map"))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN140546 = J.s_substring_2(token, 0, dot)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN140526 = self.arguments.get_1(jcN140546)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN140579 = J.s_substring_1(token, (((int(dot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN140506 = self.variables.get_2(jcN140526, jcN140579)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    args[(((int((((int(i - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = jcN140506
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                elif self.arguments.containsKey_1(token):
                    var jcN140417 = self.arguments.get_1(token)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    args[(((int((((int(i - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = jcN140417
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                elif (((J.jinstanceof(function, "GDExtensionExpression") and (function).numericParameter_1((((int((((int(i - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (not J.s_isEmpty_0(token)))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN140336 = number_1(token)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    args[(((int((((int(i - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = jcN140336
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                elif J.s_contains_1(token, "::"):
                    var jcN140248 = J.s_replace_2(token, "::this.gdUtil.", "::")
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN140236 = property_1(jcN140248)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    args[(((int((((int(i - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = jcN140236
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                else:
                    var jcN140156 = text_1(token)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    args[(((int((((int(i - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = jcN140156
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                i = J.jint(i + 1)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if J.jinstanceof(function, "GDExtensionExpression"):
            var action = function
            var getterName = action.operatorGetter_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if ((((not J.s_isEmpty_0(getterName)) and (J.jlen(args) > 2)) and (J.jlen(parameters) >= (((int(start + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                var operator = parameters[start]
                var operand = number_1(parameters[(((int(start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var target = (((int(J.jlen(action.names_pGDExtensionExpression) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                System.arraycopy_5(args, 3, args, 1, (((int(target - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var value = operand
                if ((not J.s_equals_1("=", operator))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var getter = jouter.game_pGDExtensionExpression.extensionNode_2(getterName, self.registry_pFrame)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    getter.processExtensionParams_4(args, J.jnewarray(J.jlen(args), 0), J.jnewarray(J.jlen(args), 0), J.jnewarray(J.jlen(args), 0.0))
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN141574 = getter.getReturnValue_0()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var previous = J.d_doubleValue_0((jcN141574))
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jsw1 = operator
                    var jfall1 = false
                    while true:
                        if jfall1 or jsw1 == "+":
                            jfall1 = true
                            value = (previous + operand)
                            break
                        if jfall1 or jsw1 == "-":
                            jfall1 = true
                            value = (previous - operand)
                            break
                        if jfall1 or jsw1 == "*":
                            jfall1 = true
                            value = (previous * operand)
                            break
                        if jfall1 or jsw1 == "/":
                            jfall1 = true
                            value = (float(previous) / operand)
                            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                            break
                        if jfall1 or not (jsw1 in ["+", "-", "*", "/"]):
                            jfall1 = true
                            JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Unsupported operator ") + J.jstrs(operator))))
                            return J.jnil()
                        break
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                args[target] = value
            elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        function.processExtensionParams_4(args, J.jnewarray(J.jlen(args), 0), J.jnewarray(J.jlen(args), 0), J.jnewarray(J.jlen(args), 0.0))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return function.getReturnValue_0()
    
    func condition_3(type, inverted, parameters):
        if self.receiverDeleted_pFrame:
            return false
        if J.s_startsWith_1(type, "PlayingCard::PlayingCard::Check"):
            var jrN142288 = parameters[0]
            var jcN142276 = target_1(jrN142288)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN142331 = self.arguments.getOrDefault_2(parameters[1], parameters[1])
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN142314 = J.jstr(jcN142331)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (inverted != checkCard_4(jcN142276, type, jcN142314, parameters[2]))
        if jexc_pending[0] and JThrowable.pending != null: return false
        if J.s_equals_1("GlobalVolume", type):
            var jcN142473 = jouter.game_pGDExtensionExpression.masterVolume_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jrN142492 = parameters[1]
            var jcN142508 = number_1(parameters[2])
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (inverted != GDInstructionOperands.compare_3(jcN142473, jrN142492, jcN142508))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN142552 = J.s_equals_1("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked", type)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((jcN142552 or J.s_equals_1("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked", type))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jrN142651 = parameters[0]
            var jcN142639 = target_1(jrN142651)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN142669 = J.s_endsWith_1(type, "BeenChecked")
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (inverted != self.state.justSwitched_2(jcN142639, jcN142669))
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        if J.s_equals_1("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered", type):
            var button = target_1(parameters[0])
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN142816 = button.isVisible_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (inverted != ((jcN142816 and self.state.hovered_3(button, self.util.MouseX_0(), self.util.MouseY_0()))))
        if jexc_pending[0] and JThrowable.pending != null: return false
        if J.s_equals_1("ObjectTimer", type):
            var jcN142960 = timerSeconds_1(parameters)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (inverted != ((jcN142960 > number_1(parameters[2]))))
        if jexc_pending[0] and JThrowable.pending != null: return false
        if J.s_equals_1("CompareObjectTimer", type):
            var jcN143082 = timerSeconds_1(parameters)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jrN143104 = parameters[2]
            var jcN143120 = number_1(parameters[3])
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (inverted != GDInstructionOperands.compare_3(jcN143082, jrN143104, jcN143120))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jsw2 = type
        var jfall2 = false
        var layer = null
        var path = null
        var current = null
        var numericText = null
        var number = null
        var argument = null
        var dx = null
        var dy = null
        var flag = null
        var position = null
        while true:
            if jfall2 or jsw2 == "VarGlobal":
                jfall2 = true
                var jrN143251 = parameters[0]
                var jcN143239 = indexedPath_1(jrN143251)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN143216 = numericVariable_2(jouter.game_pGDExtensionExpression, jcN143239)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jrN143271 = parameters[1]
                var jcN143287 = number_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != GDInstructionOperands.compare_3(jcN143216, jrN143271, jcN143287))
            if jfall2 or jsw2 == "NumberVariable":
                jfall2 = true
            if jfall2 or jsw2 == "BuiltinCommonInstructions::CompareNumbers":
                jfall2 = true
                var jrN143394 = parameters[0]
                var jcN143382 = number_1(jrN143394)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jrN143412 = parameters[1]
                var jcN143428 = number_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != GDInstructionOperands.compare_3(jcN143382, jrN143412, jcN143428))
            if jfall2 or jsw2 == "BehaviorActivated":
                jfall2 = true
                var jrN143525 = parameters[0]
                var jcN143513 = target_1(jrN143525)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN143560 = self.arguments.getOrDefault_2(parameters[1], parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN143543 = J.jstr(jcN143560)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != self.state.enabled_2(jcN143513, jcN143543))
            if jfall2 or jsw2 == "Speed":
                jfall2 = true
            if jfall2 or jsw2 == "Vitesse":
                jfall2 = true
                var jrN143721 = parameters[0]
                var jcN143709 = target_1(jrN143721)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN143681 = self.state.eventForces.speed_1(jcN143709)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jrN143741 = parameters[1]
                var jcN143757 = number_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != GDInstructionOperands.compare_3(jcN143681, jrN143741, jcN143757))
            if jfall2 or jsw2 == "MouseButtonPressed":
                jfall2 = true
                return (inverted != self.state.pointerDown_0())
            if jfall2 or jsw2 == "IsCursorOnObject":
                jfall2 = true
                var jrN143906 = parameters[0]
                var jcN143894 = target_1(jrN143906)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN143924 = self.util.MouseX_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN143943 = self.util.MouseY_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != self.state.hovered_3(jcN143894, jcN143924, jcN143943))
            if jfall2 or jsw2 == "CompareObjectText":
                jfall2 = true
            if jfall2 or jsw2 == "TextObject::String":
                jfall2 = true
                var jrN144053 = parameters[0]
                var jcN144041 = target_1(jrN144053)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN144034 = jcN144041.Text_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN144074 = text_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN144027 = J.s_compareTo_1(jcN144034, jcN144074)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != GDInstructionOperands.compare_3(float(jcN144027), parameters[1], 0.0))
            if jfall2 or jsw2 == "VarObjet":
                jfall2 = true
                layer = target_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return false
                path = indexedPath_1(parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN144295 = self.variables.has_2(layer.gdObject, path)
                if jexc_pending[0] and JThrowable.pending != null: return false
                current = (self.variables.get_2(layer.gdObject, path) if jcN144295 else 0)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN144433 = J.jstr(current)
                if jexc_pending[0] and JThrowable.pending != null: return false
                numericText = J.s_trim_0(jcN144433)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN144498 = J.s_isEmpty_0(numericText)
                if jexc_pending[0] and JThrowable.pending != null: return false
                number = (float(0) if jcN144498 else Double.parseDouble_1(numericText))
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jrN144598 = parameters[2]
                var jcN144614 = number_1(parameters[3])
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != GDInstructionOperands.compare_3(number, jrN144598, jcN144614))
            if jfall2 or jsw2 == "VariableChildExists2":
                jfall2 = true
                if self.arguments.containsKey_1(parameters[0]):
                    var jrN144765 = parameters[0]
                    var jcN144745 = self.arguments.get_1(jrN144765)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN144783 = text_1(parameters[1])
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    return (inverted != self.variables.has_2(jcN144745, jcN144783))
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall2 or jsw2 == "BooleanVariable":
                jfall2 = true
                if J.s_contains_1(parameters[0], "["):
                    var jcN144956 = indexedPath_1(parameters[0])
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN144925 = self.variables.get_2(self.scene, jcN144956)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN144900 = J.d_equals_1(true, jcN144925)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    return (inverted != ((jcN144900 == truth_1(parameters[1]))))
                if jexc_pending[0] and JThrowable.pending != null: return false
                if self.arguments.containsKey_1(parameters[0]):
                    var jcN145124 = self.arguments.get_1(parameters[0])
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN145107 = J.jstr(jcN145124)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN145095 = truth_1(jcN145107)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    return (inverted != ((jcN145095 == truth_1(parameters[1]))))
                if jexc_pending[0] and JThrowable.pending != null: return false
                if hasBehaviorField_1(parameters[0]):
                    var jcN145288 = behaviorField_1(parameters[0])
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN145263 = J.d_equals_1(true, jcN145288)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    return (inverted != ((jcN145263 == truth_1(parameters[1]))))
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall2 or jsw2 == "StringVariable":
                jfall2 = true
                var jcN145383 = self.arguments.containsKey_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((jcN145383 or hasBehaviorField_1(parameters[0]))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN145478 = self.arguments.containsKey_1(parameters[0])
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var source = (self.arguments.get_1(parameters[0]) if jcN145478 else behaviorField_1(parameters[0]))
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN145640 = J.jstr(source)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN145669 = text_1(parameters[2])
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN145633 = J.s_compareTo_1(jcN145640, jcN145669)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    return (inverted != GDInstructionOperands.compare_3(float(jcN145633), parameters[1], 0.0))
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall2 or jsw2 == "CompareArgumentAsString":
                jfall2 = true
                var jcN145802 = text_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN145782 = self.arguments.getOrDefault_2(jcN145802, "")
                if jexc_pending[0] and JThrowable.pending != null: return false
                argument = J.jstr(jcN145782)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN145905 = text_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN145888 = J.s_compareTo_1(argument, jcN145905)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != GDInstructionOperands.compare_3(float(jcN145888), parameters[1], 0.0))
            if jfall2 or jsw2 == "TiledSpriteObject::Opacity":
                jfall2 = true
                var jrN146035 = parameters[0]
                var jcN146023 = target_1(jrN146035)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jrN146055 = parameters[1]
                var jcN146071 = number_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != GDInstructionOperands.compare_3(jcN146023.gdObject.opacity, jrN146055, jcN146071))
            if jfall2 or jsw2 == "SceneVariableAsBoolean":
                jfall2 = true
                var jcN146168 = self.variables.get_2(self.scene, parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN146143 = J.d_equals_1(true, jcN146168)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != ((jcN146143 == truth_1(parameters[1]))))
            if jfall2 or jsw2 == "DepartScene":
                jfall2 = true
                return (inverted != self.state.sceneStarted)
            if jfall2 or jsw2 == "KeyFromTextPressed":
                jfall2 = true
                var jcN146356 = text_1(parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != self.state.held_1(jcN146356))
            if jfall2 or jsw2 == "KeyFromTextReleased":
                jfall2 = true
                var jcN146441 = text_1(parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != self.state.justReleased_1(jcN146441))
            if jfall2 or jsw2 == "CollisionNP":
                jfall2 = true
                return (inverted != collides_2(parameters[0], parameters[1]))
            if jfall2 or jsw2 == "FlippableCapability::FlippableBehavior::FlippedY":
                jfall2 = true
            if jfall2 or jsw2 == "FlippedY":
                jfall2 = true
                return (inverted != ((target_1(parameters[0]).gdObject.scaleY < 0.0)))
            if jfall2 or jsw2 == "FlippableCapability::FlippableBehavior::FlippedX":
                jfall2 = true
            if jfall2 or jsw2 == "FlippedX":
                jfall2 = true
                return (inverted != ((target_1(parameters[0]).gdObject.scaleX < 0.0)))
            if jfall2 or jsw2 == "Distance":
                jfall2 = true
                var jcN146802 = number_1((J.jstrs(parameters[0]) + J.jstrs(".CenterX()")))
                if jexc_pending[0] and JThrowable.pending != null: return false
                dx = (jcN146802 - number_1((J.jstrs(parameters[1]) + J.jstrs(".CenterX()"))))
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN146915 = number_1((J.jstrs(parameters[0]) + J.jstrs(".CenterY()")))
                if jexc_pending[0] and JThrowable.pending != null: return false
                dy = (jcN146915 - number_1((J.jstrs(parameters[1]) + J.jstrs(".CenterY()"))))
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != ((Math.hypot_2(dx, dy) <= number_1(parameters[2]))))
            if jfall2 or jsw2 == "ObjectVariableAsBoolean":
                jfall2 = true
                var jcN147158 = target_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return false
                flag = self.variables.get_2(jcN147158.gdObject, parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN147245 = J.d_equals_1(true, flag)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != ((jcN147245 == truth_1(parameters[2]))))
            if jfall2 or jsw2 == "PosX":
                jfall2 = true
            if jfall2 or jsw2 == "PosY":
                jfall2 = true
                var jrN147385 = parameters[0]
                var jcN147406 = J.s_substring_1(type, 3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                position = number_1((J.jstrs((J.jstrs((J.jstrs(jrN147385) + J.jstrs("."))) + J.jstrs(jcN147406))) + J.jstrs("()")))
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jrN147489 = parameters[1]
                var jcN147505 = number_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != GDInstructionOperands.compare_3(position, jrN147489, jcN147505))
            if jfall2 or jsw2 == "BoundingBoxCenterX":
                jfall2 = true
            if jfall2 or jsw2 == "BoundingBoxLeft":
                jfall2 = true
            if jfall2 or jsw2 == "BoundingBoxRight":
                jfall2 = true
            if jfall2 or jsw2 == "BoundingBoxCenterY":
                jfall2 = true
            if jfall2 or jsw2 == "BoundingBoxTop":
                jfall2 = true
            if jfall2 or jsw2 == "BoundingBoxBottom":
                jfall2 = true
                var jrN147688 = parameters[0]
                var jcN147676 = target_1(jrN147688)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN147652 = GDInstructionOperands.property_2(jcN147676.gdObject, type)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jrN147717 = parameters[1]
                var jcN147733 = number_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != GDInstructionOperands.compare_3(jcN147652, jrN147717, jcN147733))
            if jfall2 or jsw2 == "PickedInstancesCount":
                jfall2 = true
                var jrN147834 = parameters[0]
                var jcN147822 = layers_1(jrN147834)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN147815 = jcN147822.size_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jrN147853 = parameters[1]
                var jcN147869 = number_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != GDInstructionOperands.compare_3(float(jcN147815), jrN147853, jcN147869))
            if jfall2 or jsw2 == "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle":
                jfall2 = true
                var jcN147970 = target_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != self.scene.instructions.platforms.moving_1(jcN147970))
            if jfall2 or jsw2 == "PlatformBehavior::CanJump":
                jfall2 = true
                var jcN148063 = target_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != self.state.platforms.canJump_1(jcN148063))
            if jfall2 or jsw2 == "PlatformBehavior::IsJumping":
                jfall2 = true
                var jcN148156 = target_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != self.state.platforms.jumping_1(jcN148156))
            if jfall2 or jsw2 == "GetArgumentAsBoolean":
                jfall2 = true
                var jcN148270 = GDInstructionOperands.unquote_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN148250 = self.arguments.get_1(jcN148270)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN148233 = J.jstr(jcN148250)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != truth_1(jcN148233))
            if jfall2 or not (jsw2 in ["VarGlobal", "NumberVariable", "BuiltinCommonInstructions::CompareNumbers", "BehaviorActivated", "Speed", "Vitesse", "MouseButtonPressed", "IsCursorOnObject", "CompareObjectText", "TextObject::String", "VarObjet", "VariableChildExists2", "BooleanVariable", "StringVariable", "CompareArgumentAsString", "TiledSpriteObject::Opacity", "SceneVariableAsBoolean", "DepartScene", "KeyFromTextPressed", "KeyFromTextReleased", "CollisionNP", "FlippableCapability::FlippableBehavior::FlippedY", "FlippedY", "FlippableCapability::FlippableBehavior::FlippedX", "FlippedX", "Distance", "ObjectVariableAsBoolean", "PosX", "PosY", "BoundingBoxCenterX", "BoundingBoxLeft", "BoundingBoxRight", "BoundingBoxCenterY", "BoundingBoxTop", "BoundingBoxBottom", "PickedInstancesCount", "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle", "PlatformBehavior::CanJump", "PlatformBehavior::IsJumping", "GetArgumentAsBoolean"]):
                jfall2 = true
                break
            break
        if jexc_pending[0] and JThrowable.pending != null: return false
        if J.s_equals_1(type, "LayerVisible"):
            layer = target_1("Object")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN148434 = layer.isVisible_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (inverted != ((jcN148434 and J.s_equals_1(layer.gdObject.gdLayerName, text_1(parameters[1])))))
        if jexc_pending[0] and JThrowable.pending != null: return false
        if J.s_equals_1(type, "Visible"):
            var jcN148575 = target_1(parameters[0])
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (inverted != jcN148575.isVisible_0())
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN148618 = J.s_equals_1(type, "SourisX")
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((jcN148618 or J.s_equals_1(type, "SourisY"))) and not (jexc_pending[0] and JThrowable.pending != null):
            layer = text_1(parameters[3])
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN148755 = J.s_equals_1(type, "SourisX")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var coordinate = float(((((int(self.util.MouseX_0() + self.state.cameraLeft_1(layer)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if jcN148755 else (((int(self.util.MouseY_0() + self.state.cameraTop_1(layer)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jrN148939 = parameters[1]
            var jcN148955 = number_1(parameters[2])
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (inverted != GDInstructionOperands.compare_3(coordinate, jrN148939, jcN148955))
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        if J.s_equals_1(type, "SourisBouton"):
            return (inverted != self.state.touchStarted)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if J.s_equals_1(type, "Egal"):
            var jrN149137 = parameters[0]
            var jcN149125 = number_1(jrN149137)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jrN149155 = parameters[1]
            var jcN149171 = number_1(parameters[2])
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (inverted != GDInstructionOperands.compare_3(jcN149125, jrN149155, jcN149171))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var property = J.s_lastIndexOf_1(type, "::Property")
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (property > 0):
            var jrN149353 = parameters[1]
            var jcN149333 = self.arguments.get_1(jrN149353)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN149316 = J.jstr(jcN149333)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN149373 = J.s_substring_1(type, (((int(property + 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var name = propertyPath_2(jcN149316, jcN149373)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN149472 = target_1(parameters[0])
            if jexc_pending[0] and JThrowable.pending != null: return false
            var value = self.variables.get_2(jcN149472.gdObject, name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (J.jlen(parameters) == 2):
                return (inverted != J.d_equals_1(true, value))
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (value is String):
                var jcN149710 = text_1(parameters[3])
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN149677 = J.s_compareTo_1((value), jcN149710)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != GDInstructionOperands.compare_3(float(jcN149677), parameters[2], 0.0))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN149801 = J.d_doubleValue_0((value))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jrN149833 = parameters[2]
            var jcN149849 = number_1(parameters[3])
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (inverted != GDInstructionOperands.compare_3(jcN149801, jrN149833, jcN149849))
        if jexc_pending[0] and JThrowable.pending != null: return false
        if J.s_startsWith_1(type, (J.jstrs(self.extension) + J.jstrs("::"))):
            var jcN149973 = dispatch_2(type, parameters)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (inverted != J.d_equals_1(true, jcN149973))
        if jexc_pending[0] and JThrowable.pending != null: return false
        if J.s_equals_1("VarScene", type):
            if J.s_endsWith_1(parameters[0], "]"):
                var jrN150124 = parameters[0]
                var jcN150112 = number_1(jrN150124)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jrN150142 = parameters[1]
                var jcN150158 = number_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (inverted != GDInstructionOperands.compare_3(jcN150112, jrN150142, jcN150158))
            if jexc_pending[0] and JThrowable.pending != null: return false
            path = indexedPath_1(parameters[0])
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN150280 = self.variables.has_2(self.scene, path)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var left = (self.variables.get_2(self.scene, path) if jcN150280 else 0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN150415 = J.d_doubleValue_0((left))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jrN150447 = parameters[1]
            var jcN150463 = number_1(parameters[2])
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (inverted != GDInstructionOperands.compare_3(jcN150415, jrN150447, jcN150463))
        if jexc_pending[0] and JThrowable.pending != null: return false
        if J.s_equals_1("Angle", type):
            layer = self.arguments.get_1(parameters[0])
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jrN150654 = layer.gdObject
            var jcN150647 = jrN150654.Angle_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jrN150671 = parameters[1]
            var jcN150687 = number_1(parameters[2])
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (inverted != GDInstructionOperands.compare_3(float(jcN150647), jrN150671, jcN150687))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var instruction = GDInstruction.new().jinit_GDInstruction_6(self.scene, jouter.game_pGDExtensionExpression, J.jnewarray(0, null), type, inverted, parameters)
        if jexc_pending[0] and JThrowable.pending != null: return false
        instruction.arguments.putAll_1(self.arguments)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return instruction.execute_0()
    
    func truth_1(value):
        var jcN151028 = J.s_equalsIgnoreCase_1("true", value)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return ((jcN151028 or J.s_equalsIgnoreCase_1("yes", value)) or J.s_equals_1("1", value))
    
    func overlap_2(a, b):
        return ((((not J.jsame(a, b) and (a.gdObject.X_0() < b.gdObject.X2_0())) and (a.gdObject.X2_0() > b.gdObject.X_0())) and (a.gdObject.Y_0() < b.gdObject.Y2_0())) and (a.gdObject.Y2_0() > b.gdObject.Y_0()))
    
    func collides_2(first, second):
        if ((not self.arguments.containsKey_1(first))) and not (jexc_pending[0] and JThrowable.pending != null):
            return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var a = target_1(first)
        if jexc_pending[0] and JThrowable.pending != null: return false
        for b in J.jiterable(layers_1(second)):
            if overlap_2(a, b):
                return true
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return false
    
    func separate_2(a, b):
        if ((not overlap_2(a, b))) and not (jexc_pending[0] and JThrowable.pending != null):
            return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN151865 = b.gdObject.X_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var left = (((int(jcN151865 - a.gdObject.X2_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN151948 = b.gdObject.X2_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var right = (((int(jcN151948 - a.gdObject.X_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN152031 = b.gdObject.Y_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var top = (((int(jcN152031 - a.gdObject.Y2_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN152114 = b.gdObject.Y2_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var bottom = (((int(jcN152114 - a.gdObject.Y_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        var dx = (left if (Math.abs_1(left) < Math.abs_1(right)) else right)
        if jexc_pending[0] and JThrowable.pending != null: return
        var dy = (top if (Math.abs_1(top) < Math.abs_1(bottom)) else bottom)
        if jexc_pending[0] and JThrowable.pending != null: return
        var horizontal = (Math.abs_1(dx) < Math.abs_1(dy))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jrN152513 = a.gdObject
        var jcN152506 = jrN152513.X_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jrN152570 = a.gdObject
        var jcN152563 = jrN152570.Y_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN152616 = a.getZP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        a.setPosition_3((((int(jcN152506 + ((dx if horizontal else 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN152563 + ((0 if horizontal else dy))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN152616)
        if jexc_pending[0] and JThrowable.pending != null: return
        a.updateGDObject_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func target_1(name):
        var value = self.arguments.get_1(name)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if (not (J.jinstanceof(value, "GDGameLayer"))):
            JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Missing object ") + J.jstrs(name))))
            return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return value
    
    func propertyPath_2(behavior, property):
        return (J.jstrs((J.jstrs((J.jstrs("__behavior.") + J.jstrs(behavior))) + J.jstrs("."))) + J.jstrs(property))
    
    func defaultValue_3(key, type, value):
        var jcN153352 = self.arguments.get_1("Behavior")
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN153335 = J.jstr(jcN153352)
        if jexc_pending[0] and JThrowable.pending != null: return
        var path = propertyPath_2(jcN153335, key)
        if jexc_pending[0] and JThrowable.pending != null: return
        var owner = target_1("Object")
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not self.variables.has_2(owner.gdObject, path))) and not (jexc_pending[0] and JThrowable.pending != null):
            var initial = null
            if J.s_equals_1(type, "Number"):
                var jcN153710 = J.s_isEmpty_0(value)
                if jexc_pending[0] and JThrowable.pending != null: return
                initial = (0.0 if jcN153710 else Double.parseDouble_1(J.s_replace_2(value, 44, 46)))
                if jexc_pending[0] and JThrowable.pending != null: return
            elif J.s_equals_1(type, "Boolean"):
                initial = Boolean.valueOf_1(value)
                if jexc_pending[0] and JThrowable.pending != null: return
            else:
                initial = value
            if jexc_pending[0] and JThrowable.pending != null: return
            self.variables.set_3(owner.gdObject, path, initial)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func fieldPath_1(key):
        var jcN153990 = self.arguments.get_1("Behavior")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN153973 = J.jstr(jcN153990)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return propertyPath_2(jcN153973, key)
    
    func hasBehaviorField_1(key):
        var jcN154097 = self.arguments.containsKey_1("Behavior")
        if jexc_pending[0] and JThrowable.pending != null: return false
        return ((jcN154097 and J.jinstanceof(self.arguments.get_1("Object"), "GDGameLayer")) and self.variables.has_2(target_1("Object").gdObject, fieldPath_1(key)))
    
    func behaviorField_1(key):
        var jcN154328 = target_1("Object")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN154347 = fieldPath_1(key)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return self.variables.get_2(jcN154328.gdObject, jcN154347)
    
    func text_1(value):
        var expression = J.s_trim_0(value)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN154501 = self.arguments.containsKey_1(expression)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if (((not jcN154501) and hasBehaviorField_1(expression))) and not (jexc_pending[0] and JThrowable.pending != null):
            var field = behaviorField_1(expression)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if (field is String):
                return field
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var dot = J.s_indexOf_1(expression, 46)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var separator = J.s_indexOf_1(expression, "::")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if ((((((((dot > 0) and (separator > dot)) and J.s_endsWith_1(expression, "()")) and (J.s_indexOf_1(expression, 40) == (((int(J.s_length_0(expression) - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and J.jinstanceof(self.arguments.get_1(J.s_substring_2(expression, 0, dot)), "GDGameLayer")) and (J.s_indexOf_1(expression, 32) < 0)) and (J.s_indexOf_1(expression, 43) < 0))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN155093 = J.s_replace_2(expression, "::this.gdUtil.", "::")
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN155081 = property_1(jcN155093)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            return J.jstr(jcN155081)
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return super.text_1(value)
    func text_1_String(value):
        return text_1(value)
    
    func property_1(expression):
        var dot = J.s_indexOf_1(expression, 46)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var marker = J.s_indexOf_1(expression, "::")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var name = J.s_substring_2(expression, (((int(dot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), marker)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN155445 = self.arguments.getOrDefault_2(name, name)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var behavior = J.jstr(jcN155445)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN155531 = J.s_substring_2(expression, 0, dot)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var owner = target_1(jcN155531)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN155636 = J.s_length_0(expression)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var member = J.s_substring_2(expression, (((int(marker + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN155636 - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN155682 = J.s_equals_1("PlayingCard", behavior)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if ((jcN155682 or ((J.s_equals_1("Behavior", name) and J.s_equals_1("PlayingCard", self.behaviorType))))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN155780 = J.s_equals_1("Value", member)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if (((jcN155780 or J.s_equals_1("SuiteId", member)) or J.s_equals_1("Id", member))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN155876 = cardId_2(owner, behavior)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return GDInstructionOperands.cardNumber_2(jcN155876, member)
            elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if J.s_equals_1(member, "MaxSpeed"):
            return self.state.platforms.maximumSpeed_1(owner)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if J.s_startsWith_1(member, "Property"):
            var jrN156053 = owner.gdObject
            var jcN156089 = J.s_substring_1(member, 8)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN156069 = propertyPath_2(behavior, jcN156089)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            return self.variables.get_2(jrN156053, jcN156069)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN156145 = J.s_equals_1("Behavior", name)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var type = (self.behaviorType if (jcN156145 and (not J.s_isEmpty_0(self.behaviorType))) else behavior)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var node = jouter.game_pGDExtensionExpression.extensionNode_2((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs(self.extension) + J.jstrs("__"))) + J.jstrs(type))) + J.jstrs("__"))) + J.jstrs(member))) + J.jstrs("GDNode")), self.registry_pFrame)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        node.processExtensionParams_4([self, owner, behavior], J.jnewarray(3, 0), J.jnewarray(3, 0), J.jnewarray(3, 0.0))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return node.getReturnValue_0()
    
    func number_1(source):
        var jcN156604 = J.s_trim_0(source)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN156597 = J.s_replace_2(jcN156604, "::this.gdUtil.", "::")
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var expression = J.s_replace_2(jcN156597, "this.gdUtil.", "")
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_startsWith_1(expression, "PlayingCard::"):
            return super.number_1(expression)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN156727 = hasBehaviorField_1(expression)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if ((jcN156727 and J.jinstanceof(behaviorField_1(expression), "Number"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN156805 = behaviorField_1(expression)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return J.d_doubleValue_0((jcN156805))
        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_startsWith_1(expression, "Inventories["):
            var jcN156888 = structurePath_1(expression)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return super.number_1(jcN156888)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN156923 = J.s_startsWith_1(expression, "round(")
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if ((jcN156923 and J.s_endsWith_1(expression, ")"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN157032 = J.s_length_0(expression)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jcN157007 = J.s_substring_2(expression, 6, (((int(jcN157032 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jcN156995 = number_1(jcN157007)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return float(Math.round_1(jcN156995))
        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN157070 = J.s_startsWith_1(expression, "RandomFloatInRange(")
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if ((jcN157070 and J.s_endsWith_1(expression, ")"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN157165 = J.s_length_0(expression)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var args = J.s_substring_2(expression, 19, (((int(jcN157165 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var split = GDInstructionOperands.operator_2(args, ",")
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jcN157300 = J.s_substring_2(args, 0, split)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jcN157288 = number_1(jcN157300)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jcN157345 = J.s_substring_1(args, (((int(split + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jcN157333 = number_1(jcN157345)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return float(self.util.RandomFloatInRange_2_double_double(jcN157288, jcN157333))
        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN157396 = J.s_startsWith_1(expression, "max(")
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if ((jcN157396 and J.s_endsWith_1(expression, ")"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN157491 = J.s_length_0(expression)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var args = J.s_substring_2(expression, 4, (((int(jcN157491 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var split = GDInstructionOperands.operator_2(args, ",")
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jcN157623 = J.s_substring_2(args, 0, split)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jcN157611 = number_1(jcN157623)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jcN157668 = J.s_substring_1(args, (((int(split + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jcN157656 = number_1(jcN157668)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return Math.max_2(jcN157611, jcN157656)
        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var dot = J.s_indexOf_1(expression, 46)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if ((((((((((dot > 0) and (J.s_indexOf_1(expression, "::") > dot)) and J.jinstanceof(self.arguments.get_1(J.s_substring_2(expression, 0, dot)), "GDGameLayer")) and J.s_endsWith_1(expression, "()")) and (J.s_indexOf_1(expression, 40) == (((int(J.s_length_0(expression) - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (J.s_indexOf_1(expression, 42) < 0)) and (J.s_indexOf_1(expression, 47) < 0)) and (J.s_indexOf_1(expression, 43) < 0)) and (J.s_indexOf_1(expression, 45) < 0))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN158155 = property_1(expression)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return J.d_doubleValue_0((jcN158155))
        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return super.number_1(expression)
    func number_1_String(source):
        return number_1(source)
    
    func paintColor_3(drawing, color, alpha):
        var first = J.s_indexOf_1(color, 59)
        if jexc_pending[0] and JThrowable.pending != null: return
        var last = J.s_lastIndexOf_1(color, 59)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN158439 = J.s_substring_2(color, 0, first)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN158422 = Integer.parseInt_1(jcN158439)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN158498 = J.s_substring_2(color, (((int(first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), last)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN158481 = Integer.parseInt_1(jcN158498)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN158567 = J.s_substring_1(color, (((int(last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var rgb = (((int((((int((((int(jcN158422 * 65536) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(jcN158481 * 256) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + Integer.parseInt_1(jcN158567)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN158645 = BasicColorFactory.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN158638 = jcN158645.createInstanceA_2(J.jint(alpha << (24 & 31)), rgb)
        if jexc_pending[0] and JThrowable.pending != null: return
        drawing.addFillColor_1(jcN158638)
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func draw_2(kind, args):
        var drawing = target_1(args[0]).primitiveDrawing
        if jexc_pending[0] and JThrowable.pending != null: return
        var jsw3 = kind
        var jfall3 = false
        var x = null
        var y = null
        var right = null
        var bottom = null
        var border = null
        var cx = null
        var cy = null
        var radius = null
        while true:
            if jfall3 or jsw3 == "FillOpacity":
                jfall3 = true
                var jcN158921 = number_1(args[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.opacity_pFrame = J.jd2i(jcN158921)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall3 or jsw3 == "OutlineOpacity":
                jfall3 = true
                var jcN158998 = number_1(args[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.outlineOpacity_pFrame = J.jd2i(jcN158998)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall3 or jsw3 == "OutlineSize":
                jfall3 = true
                var jcN159075 = number_1(args[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.outlineWidth_pFrame = J.jd2i(jcN159075)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall3 or jsw3 == "FillColor":
                jfall3 = true
                var jcN159149 = color_1(args[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.fillColor_pFrame = jcN159149
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall3 or jsw3 == "OutlineColor":
                jfall3 = true
                var jcN159218 = color_1(args[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.outlineColor_pFrame = jcN159218
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall3 or jsw3 == "Rectangle":
                jfall3 = true
                x = J.jd2i(number_1(args[1]))
                if jexc_pending[0] and JThrowable.pending != null: return
                y = J.jd2i(number_1(args[2]))
                if jexc_pending[0] and JThrowable.pending != null: return
                right = J.jd2i(number_1(args[3]))
                if jexc_pending[0] and JThrowable.pending != null: return
                bottom = J.jd2i(number_1(args[4]))
                if jexc_pending[0] and JThrowable.pending != null: return
                border = self.outlineWidth_pFrame
                if (border > 0):
                    paintColor_3(drawing, self.outlineColor_pFrame, self.outlineOpacity_pFrame)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    drawing.addFillRectangle_4(x, y, right, bottom)
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                paintColor_3(drawing, self.fillColor_pFrame, self.opacity_pFrame)
                if jexc_pending[0] and JThrowable.pending != null: return
                drawing.addFillRectangle_4((((int(x + border) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + border) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(right - border) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(bottom - border) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall3 or jsw3 == "Circle":
                jfall3 = true
                cx = J.jd2i(number_1(args[1]))
                if jexc_pending[0] and JThrowable.pending != null: return
                cy = J.jd2i(number_1(args[2]))
                if jexc_pending[0] and JThrowable.pending != null: return
                radius = J.jd2i(number_1(args[3]))
                if jexc_pending[0] and JThrowable.pending != null: return
                paintColor_3(drawing, self.fillColor_pFrame, self.opacity_pFrame)
                if jexc_pending[0] and JThrowable.pending != null: return
                if true:
                    var row = J.jint(-radius)
                    while ((row <= radius)):
                        var chord = J.jd2i(Math.sqrt_1(((float(radius) * float(radius)) - (float(row) * float(row)))))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        drawing.addFillRectangle_4((((int(cx - chord) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(cy + row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(cx + chord) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(cy + row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        row = J.jint(row + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall3 or not (jsw3 in ["FillOpacity", "OutlineOpacity", "OutlineSize", "FillColor", "OutlineColor", "Rectangle", "Circle"]):
                jfall3 = true
                JThrowable.jraise(UnsupportedOperationException.new().jinit_UnsupportedOperationException_1((J.jstrs("Primitive drawing ") + J.jstrs(kind))))
                return
            break
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func color_1(arg):
        var jcN160617 = J.s_contains_1(arg, "::")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return (J.jstr(property_1(J.s_replace_2(arg, "::this.gdUtil.", "::"))) if jcN160617 else text_1(arg))
    
    func action_3(type, inverted, parameters):
        if self.receiverDeleted_pFrame:
            return
        var jsw4 = type
        var jfall4 = false
        var outline = null
        var shadow = null
        var label = null
        var content = null
        var eventAction = null
        var actionArgs = null
        var action = null
        var turning = null
        var difference = null
        var speedLimit = null
        var maxTurn = null
        var rotated = null
        var aimed = null
        var dx = null
        var dy = null
        var direction = null
        var operation = null
        var copyOut = null
        var operands = null
        var instruction = null
        var effect = null
        var name = null
        var created = null
        var target = null
        var size = null
        var ownerLayer = null
        var fieldName = null
        var prefix = null
        while true:
            if jfall4 or jsw4 == "PlayingCard::PlayingCard::SetCardId":
                jfall4 = true
                var jrN160871 = parameters[0]
                var jcN160859 = target_1(jrN160871)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN160926 = parameters[1]
                var jrN160942 = parameters[1]
                var jcN160906 = self.arguments.getOrDefault_2(jrN160926, jrN160942)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN160889 = J.jstr(jcN160906)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN160962 = number_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                setCardId_3(jcN160859, jcN160889, jcN160962)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "Tween::TweenBehavior::AddObjectWidthTween2":
                jfall4 = true
            if jfall4 or jsw4 == "Tween::TweenBehavior::AddObjectHeightTween2":
                jfall4 = true
                var jrN161070 = parameters[0]
                var jcN161058 = target_1(jrN161070)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN161100 = parameters[2]
                var jcN161088 = text_1(jrN161100)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN161118 = J.s_endsWith_1(type, "WidthTween2")
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN161153 = parameters[3]
                var jcN161141 = number_1(jrN161153)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN161183 = parameters[4]
                var jcN161171 = text_1(jrN161183)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN161201 = self.state.sceneTime_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN161246 = parameters[5]
                var jcN161234 = number_1(jrN161246)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN161271 = truth_1(parameters[6])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.tweens.startSize_8(jcN161058, jcN161088, jcN161118, jcN161141, jcN161171, jcN161201, J.jd2l(((1000.0 * jcN161234))), jcN161271)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "TextObject::ChangeColor":
                jfall4 = true
                var jrN161356 = parameters[0]
                var jcN161344 = target_1(jrN161356)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN161337 = jcN161344.textStyle_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN161393 = text_1(parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN161376 = GDRichText.rgb_1(jcN161393)
                if jexc_pending[0] and JThrowable.pending != null: return
                jcN161337.color = jcN161376
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "TextObject::ShowShadow":
                jfall4 = true
                var jrN161479 = parameters[0]
                var jcN161467 = target_1(jrN161479)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN161460 = jcN161467.textStyle_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN161503 = J.s_equals_1("yes", parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                jcN161460.shadow = (jcN161503 or Boolean.parseBoolean_1(parameters[1]))
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "TextObject::SetOutline":
                jfall4 = true
                var jcN161616 = target_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                outline = jcN161616.textStyle_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN161703 = text_1(parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN161686 = GDRichText.rgb_1(jcN161703)
                if jexc_pending[0] and JThrowable.pending != null: return
                outline.outline = jcN161686
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN161763 = number_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                outline.outlineWidth = J.jd2i(jcN161763)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "TextObject::SetShadow":
                jfall4 = true
                var jcN161844 = target_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                shadow = jcN161844.textStyle_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN161931 = text_1(parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN161914 = GDRichText.rgb_1(jcN161931)
                if jexc_pending[0] and JThrowable.pending != null: return
                shadow.shadowColor = jcN161914
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN161991 = number_1(parameters[3])
                if jexc_pending[0] and JThrowable.pending != null: return
                shadow.distance = J.jd2i(jcN161991)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN162051 = number_1(parameters[4])
                if jexc_pending[0] and JThrowable.pending != null: return
                shadow.direction = jcN162051
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "TextObject::Text::SetFontSize":
                jfall4 = true
                var jrN162135 = parameters[0]
                var jcN162123 = target_1(jrN162135)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN162116 = jcN162123.textStyle_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN162179 = number_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                jcN162116.size = Math.max_2(1, J.jd2i(jcN162179))
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "TextObject::String":
                jfall4 = true
                label = target_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                content = text_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN162388 = J.s_equals_1("+", parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                label.setText_1_String(((J.jstrs(label.Text_0()) + J.jstrs(content)) if jcN162388 else content))
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "TiledSpriteObject::Opacity":
                jfall4 = true
            if jfall4 or jsw4 == "SetX":
                jfall4 = true
            if jfall4 or jsw4 == "SetY":
                jfall4 = true
                var jcN162526 = J.s_equals_1(type, "SetX")
                if jexc_pending[0] and JThrowable.pending != null: return
                eventAction = ("MettreX" if jcN162526 else ("MettreY" if J.s_equals_1(type, "SetY") else ("Opacity" if J.s_equals_1(type, "TiledSpriteObject::Opacity") else type)))
                if jexc_pending[0] and JThrowable.pending != null: return
                actionArgs = Arrays.copyOf_2(parameters, J.jlen(parameters))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN162729 = J.s_equals_1(type, "SetX")
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((jcN162729 or J.s_equals_1(type, "SetY"))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN162821 = number_1(parameters[2])
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN162804 = Double.toString_1(jcN162821)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    actionArgs[2] = jcN162804
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                action = GDInstruction.new().jinit_GDInstruction_6(self.scene, jouter.game_pGDExtensionExpression, J.jnewarray(0, null), eventAction, false, actionArgs)
                if jexc_pending[0] and JThrowable.pending != null: return
                action.arguments.putAll_1(self.arguments)
                if jexc_pending[0] and JThrowable.pending != null: return
                action.execute_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "RotateTowardAngle":
                jfall4 = true
                turning = target_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN163168 = parameters[1]
                var jcN163156 = number_1(jrN163168)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN163186 = turning.gdObject.Angle_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                difference = Math.IEEEremainder_2((jcN163156 - float(jcN163186)), 360.0)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN163264 = number_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                speedLimit = Math.abs_1(jcN163264)
                if jexc_pending[0] and JThrowable.pending != null: return
                maxTurn = (float(180) if (speedLimit == 0.0) else (speedLimit * self.util.TimeDelta_0()))
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.eventForces.rotate_2(turning, Math.max_2((-maxTurn), Math.min_2(maxTurn, difference)))
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "SetAngle":
                jfall4 = true
                rotated = target_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN163597 = rotated.gdObject
                var jcN163635 = number_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                jrN163597.setAngle_2(J.jshort(Math.round_1(jcN163635)), rotated)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "AddForceTowardPosition":
                jfall4 = true
            if jfall4 or jsw4 == "RotateTowardPosition":
                jfall4 = true
                aimed = target_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN163801 = number_1(parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                dx = (jcN163801 - float(aimed.gdObject.CenterX_0()))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN163890 = number_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                dy = (jcN163890 - float(aimed.gdObject.CenterY_0()))
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((dx == 0.0) and (dy == 0.0)):
                    return
                direction = Math.toDegrees_1(Math.atan2_2(dy, dx))
                if jexc_pending[0] and JThrowable.pending != null: return
                if J.s_equals_1("AddForceTowardPosition", type):
                    var jcN164619 = number_1(parameters[3])
                    if jexc_pending[0] and JThrowable.pending != null: return
                    self.state.eventForces.add_3(aimed, direction, jcN164619)
                    if jexc_pending[0] and JThrowable.pending != null: return
                else:
                    var current = float(aimed.gdObject.Angle_0())
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN164214 = number_1(parameters[3])
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var speed = Math.abs_1(jcN164214)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var limit = (float(180) if (speed == 0.0) else (speed * self.util.TimeDelta_0()))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var turn = Math.IEEEremainder_2((direction - current), 360)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    aimed.gdObject.setAngle_2(J.jshort(Math.round_1((current + Math.max_2((-limit), Math.min_2(limit, turn))))), aimed)
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "AddForceAL":
                jfall4 = true
                var jrN164717 = parameters[0]
                var jcN164705 = target_1(jrN164717)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN164747 = parameters[1]
                var jcN164735 = number_1(jrN164747)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN164765 = number_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.eventForces.add_3(jcN164705, jcN164735, jcN164765)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "ClearForces":
                jfall4 = true
            if jfall4 or jsw4 == "Arreter":
                jfall4 = true
                var jcN164861 = target_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.eventForces.stop_1(jcN164861)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "SetNumberVariable":
                jfall4 = true
                if hasBehaviorField_1(parameters[0]):
                    var jcN164973 = target_1("Object")
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN164992 = fieldPath_1(parameters[0])
                    if jexc_pending[0] and JThrowable.pending != null: return
                    assign_4(jcN164973.gdObject, jcN164992, parameters[1], parameters[2])
                    if jexc_pending[0] and JThrowable.pending != null: return
                    return
                if jexc_pending[0] and JThrowable.pending != null: return
                assign_3(parameters[0], parameters[1], parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "SetBooleanVariable":
                jfall4 = true
                if hasBehaviorField_1(parameters[0]):
                    var jcN165216 = target_1("Object")
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jrN165247 = parameters[0]
                    var jcN165235 = fieldPath_1(jrN165247)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN165265 = truth_1(parameters[1])
                    if jexc_pending[0] and JThrowable.pending != null: return
                    self.variables.set_3(jcN165216.gdObject, jcN165235, jcN165265)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    return
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jfall4 or jsw4 == "SetStringVariable":
                jfall4 = true
                var jcN165334 = hasBehaviorField_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                if (((not jcN165334) and J.s_equals_1("=", parameters[1]))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jrN165448 = parameters[0]
                    var jcN165436 = indexedPath_1(jrN165448)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN165466 = text_1(parameters[2])
                    if jexc_pending[0] and JThrowable.pending != null: return
                    self.variables.set_3(self.scene, jcN165436, jcN165466)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                if hasBehaviorField_1(parameters[0]):
                    var jcN165564 = J.s_equals_1("+", parameters[1])
                    if jexc_pending[0] and JThrowable.pending != null: return
                    prefix = (J.jstr(behaviorField_1(parameters[0])) if jcN165564 else "")
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN165695 = target_1("Object")
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jrN165726 = parameters[0]
                    var jcN165714 = fieldPath_1(jrN165726)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN165756 = text_1(parameters[2])
                    if jexc_pending[0] and JThrowable.pending != null: return
                    self.variables.set_3(jcN165695.gdObject, jcN165714, (J.jstrs(prefix) + J.jstr(jcN165756)))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    return
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jfall4 or jsw4 == "PlaySound":
                jfall4 = true
                jouter.game_pGDExtensionExpression.playExtensionSound_1(parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "SceneVariablePushNumber":
                jfall4 = true
            if jfall4 or jsw4 == "SceneVariableRemoveAt":
                jfall4 = true
            if jfall4 or jsw4 == "GlobalVariableRemoveAt":
                jfall4 = true
            if jfall4 or jsw4 == "GlobalVariablePushString":
                jfall4 = true
            if jfall4 or jsw4 == "PushStringToObjectVariable":
                jfall4 = true
            if jfall4 or jsw4 == "CopyVariableToArgument":
                jfall4 = true
            if jfall4 or jsw4 == "CopyVariableToArgument2":
                jfall4 = true
            if jfall4 or jsw4 == "CopyArgumentToVariable":
                jfall4 = true
            if jfall4 or jsw4 == "CopyArgumentToVariable2":
                jfall4 = true
            if jfall4 or jsw4 == "SetZOrder":
                jfall4 = true
            if jfall4 or jsw4 == "VariableRemoveChild":
                jfall4 = true
                operation = ("CopyArgumentToVariable2" if J.s_equals_1("CopyArgumentToVariable", type) else type)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN166101 = J.s_equals_1(type, "CopyVariableToArgument")
                if jexc_pending[0] and JThrowable.pending != null: return
                copyOut = (jcN166101 or J.s_equals_1(type, "CopyVariableToArgument2"))
                if jexc_pending[0] and JThrowable.pending != null: return
                operands = ([parameters[0], indexedPath_1(parameters[1])] if copyOut else parameters)
                if jexc_pending[0] and JThrowable.pending != null: return
                instruction = GDInstruction.new().jinit_GDInstruction_6(self.scene, jouter.game_pGDExtensionExpression, J.jnewarray(0, null), operation, false, operands)
                if jexc_pending[0] and JThrowable.pending != null: return
                instruction.arguments.putAll_1(self.arguments)
                if jexc_pending[0] and JThrowable.pending != null: return
                instruction.execute_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "ResetTimer":
                jfall4 = true
                var jcN166508 = text_1(parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.resetTimer_1(jcN166508)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "RemoveTimer":
                jfall4 = true
                var jcN166583 = text_1(parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.removeTimer_1(jcN166583)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "ModVarGlobal":
                jfall4 = true
                var jcN166661 = indexedPath_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                assign_4(jouter.game_pGDExtensionExpression, jcN166661, parameters[1], parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "ModVarGlobalTxt":
                jfall4 = true
                if true:
                    var path = indexedPath_1(parameters[0])
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN166839 = J.s_equals_1("+", parameters[1])
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var before = (J.d_toString_0(self.variables.get_2(jouter.game_pGDExtensionExpression, path)) if (jcN166839 and self.variables.has_2(jouter.game_pGDExtensionExpression, path)) else "")
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN167036 = text_1(parameters[2])
                    if jexc_pending[0] and JThrowable.pending != null: return
                    self.variables.set_3(jouter.game_pGDExtensionExpression, path, (J.jstrs(before) + J.jstr(jcN167036)))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    return
                if jexc_pending[0] and JThrowable.pending != null: return
            if jfall4 or jsw4 == "SetGlobalVariableAsBoolean":
                jfall4 = true
                var jrN167137 = parameters[0]
                var jcN167125 = indexedPath_1(jrN167137)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN167155 = truth_1(parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.variables.set_3(jouter.game_pGDExtensionExpression, jcN167125, jcN167155)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "ResetObjectTimer":
                jfall4 = true
                var jrN167242 = parameters[0]
                var jcN167230 = target_1(jrN167242)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN167260 = text_1(parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.resetObjectTimer_2(jcN167230, jcN167260)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "RemoveObjectTimer":
                jfall4 = true
                var jrN167347 = parameters[0]
                var jcN167335 = target_1(jrN167347)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN167365 = text_1(parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.removeObjectTimer_2(jcN167335, jcN167365)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "SetReturnBoolean":
                jfall4 = true
                var jcN167435 = truth_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.returned_pFrame = jcN167435
                if jexc_pending[0] and JThrowable.pending != null: return
                self.hasReturn_pFrame = true
                return
            if jfall4 or jsw4 == "SetReturnString":
                jfall4 = true
                var jcN167528 = text_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.returned_pFrame = jcN167528
                if jexc_pending[0] and JThrowable.pending != null: return
                self.hasReturn_pFrame = true
                return
            if jfall4 or jsw4 == "EnableEffect":
                jfall4 = true
            if jfall4 or jsw4 == "SetEffectStringParameter":
                jfall4 = true
                effect = GDInstruction.new().jinit_GDInstruction_6(self.scene, jouter.game_pGDExtensionExpression, J.jnewarray(0, null), type, false, parameters)
                if jexc_pending[0] and JThrowable.pending != null: return
                effect.arguments.putAll_1(self.arguments)
                if jexc_pending[0] and JThrowable.pending != null: return
                effect.execute_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "SetSceneVariableAsBoolean":
                jfall4 = true
                var jrN167857 = parameters[0]
                var jcN167845 = indexedPath_1(jrN167857)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN167875 = truth_1(parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.variables.set_3(self.scene, jcN167845, jcN167875)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "Create":
                jfall4 = true
                name = parameters[1]
                if ((not self.factories_pFrame.containsKey_1(name))) and not (jexc_pending[0] and JThrowable.pending != null):
                    JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("No creation binding for ") + J.jstrs(name))))
                    return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN168084 = self.factories_pFrame.get_1(name)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN168142 = parameters[2]
                var jcN168130 = number_1(jrN168142)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN168180 = parameters[3]
                var jcN168168 = number_1(jrN168180)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN168203 = text_1(parameters[4])
                if jexc_pending[0] and JThrowable.pending != null: return
                created = jcN168084.create_4(self.state, J.jd2i(jcN168130), J.jd2i(jcN168168), jcN168203)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN168261 = layers_1(name)
                if jexc_pending[0] and JThrowable.pending != null: return
                jcN168261.add_1(created)
                if jexc_pending[0] and JThrowable.pending != null: return
                select_2(name, created)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "ChangeWidth":
                jfall4 = true
            if jfall4 or jsw4 == "ChangeHeight":
                jfall4 = true
                target = target_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                size = J.jd2i(number_1(parameters[2]))
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((not J.s_equals_1("=", parameters[1]))) and not (jexc_pending[0] and JThrowable.pending != null):
                    JThrowable.jraise(UnsupportedOperationException.new().jinit_UnsupportedOperationException_1((J.jstrs((J.jstrs(type) + J.jstrs(" "))) + J.jstrs(parameters[1]))))
                    return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN168608 = target.gdObject
                var jcN168629 = J.s_equals_1(type, "ChangeWidth")
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN168688 = J.s_equals_1(type, "ChangeHeight")
                if jexc_pending[0] and JThrowable.pending != null: return
                jrN168608.updateSize_2((size if jcN168629 else target.gdObject.width), (size if jcN168688 else target.gdObject.height))
                if jexc_pending[0] and JThrowable.pending != null: return
                target.updateSize_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "Delete":
                jfall4 = true
                for anyType in J.jiterable(layers_1(parameters[0])):
                    if ((not anyType.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                        anyType.setDestroyed_1(true)
                        if jexc_pending[0] and JThrowable.pending != null: return
                    elif jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN168926 = layers_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                jcN168926.clear_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN168965 = J.s_equals_1("Object", parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((jcN168965 and self.arguments.containsKey_1("Behavior"))) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.receiverDeleted_pFrame = true
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                self.arguments.remove_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "TopDownMovementBehavior::SimulateLeftKey":
                jfall4 = true
            if jfall4 or jsw4 == "TopDownMovementBehavior::SimulateRightKey":
                jfall4 = true
            if jfall4 or jsw4 == "TopDownMovementBehavior::SimulateUpKey":
                jfall4 = true
            if jfall4 or jsw4 == "TopDownMovementBehavior::SimulateDownKey":
                jfall4 = true
                var jrN169198 = parameters[0]
                var jcN169186 = target_1(jrN169198)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN169237 = J.s_indexOf_1(type, "::Simulate")
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN169269 = J.s_length_0(type)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN169216 = J.s_substring_2(type, (((int(jcN169237 + 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN169269 - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.topDown.control_2(jcN169186, jcN169216)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "PlatformBehavior::SimulateRightKey":
                jfall4 = true
            if jfall4 or jsw4 == "PlatformBehavior::SimulateLeftKey":
                jfall4 = true
                var jrN169370 = parameters[0]
                var jcN169358 = target_1(jrN169370)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN169391 = J.s_endsWith_1(type, "RightKey")
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.platforms.control_2(jcN169358, ("Right" if jcN169391 else "Left"))
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "PlatformBehavior::MaxSpeed":
                jfall4 = true
                var jrN169488 = parameters[0]
                var jcN169476 = target_1(jrN169488)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN169506 = number_1(parameters[3])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.platforms.setMaximumSpeed_2(jcN169476, jcN169506)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "PlatformBehavior::IgnoreDefaultControls":
                jfall4 = true
                var jrN169601 = parameters[0]
                var jcN169589 = target_1(jrN169601)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN169619 = truth_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.platforms.ignoreControls_2(jcN169589, jcN169619)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "PlatformBehavior::ChangePlatformType":
                jfall4 = true
                var jrN169714 = parameters[0]
                var jcN169702 = target_1(jrN169714)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN169745 = text_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN169732 = J.s_equals_1("Jumpthru", jcN169745)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.platforms.jumpThrough_2(jcN169702, jcN169732)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "SetBooleanObjectVariable":
                jfall4 = true
            if jfall4 or jsw4 == "SetObjectVariableAsBoolean":
                jfall4 = true
                var jrN169854 = parameters[0]
                var jcN169842 = target_1(jrN169854)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN169873 = parameters[1]
                var jcN169889 = truth_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.variables.set_3(jcN169842.gdObject, jrN169873, jcN169889)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "SeparateFromObjects":
                jfall4 = true
                for other in J.jiterable(layers_1(parameters[1])):
                    var jcN169964 = target_1(parameters[0])
                    if jexc_pending[0] and JThrowable.pending != null: return
                    separate_2(jcN169964, other)
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "SetStringObjectVariable":
                jfall4 = true
                ownerLayer = target_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                fieldName = indexedPath_1(parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN170240 = J.s_equals_1("+", parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                prefix = (J.jstr(self.variables.get_2(ownerLayer.gdObject, fieldName)) if (jcN170240 and self.variables.has_2(ownerLayer.gdObject, fieldName)) else "")
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN170427 = ownerLayer.gdObject
                var jcN170463 = text_1(parameters[3])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.variables.set_3(jrN170427, fieldName, (J.jstrs(prefix) + J.jstr(jcN170463)))
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or jsw4 == "SetNumberObjectVariable":
                jfall4 = true
            if jfall4 or jsw4 == "ModVarObjet":
                jfall4 = true
                var jcN170551 = target_1(parameters[0])
                if jexc_pending[0] and JThrowable.pending != null: return
                assign_4(jcN170551.gdObject, parameters[1], parameters[2], parameters[3])
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall4 or not (jsw4 in ["PlayingCard::PlayingCard::SetCardId", "Tween::TweenBehavior::AddObjectWidthTween2", "Tween::TweenBehavior::AddObjectHeightTween2", "TextObject::ChangeColor", "TextObject::ShowShadow", "TextObject::SetOutline", "TextObject::SetShadow", "TextObject::Text::SetFontSize", "TextObject::String", "TiledSpriteObject::Opacity", "SetX", "SetY", "RotateTowardAngle", "SetAngle", "AddForceTowardPosition", "RotateTowardPosition", "AddForceAL", "ClearForces", "Arreter", "SetNumberVariable", "SetBooleanVariable", "SetStringVariable", "PlaySound", "SceneVariablePushNumber", "SceneVariableRemoveAt", "GlobalVariableRemoveAt", "GlobalVariablePushString", "PushStringToObjectVariable", "CopyVariableToArgument", "CopyVariableToArgument2", "CopyArgumentToVariable", "CopyArgumentToVariable2", "SetZOrder", "VariableRemoveChild", "ResetTimer", "RemoveTimer", "ModVarGlobal", "ModVarGlobalTxt", "SetGlobalVariableAsBoolean", "ResetObjectTimer", "RemoveObjectTimer", "SetReturnBoolean", "SetReturnString", "EnableEffect", "SetEffectStringParameter", "SetSceneVariableAsBoolean", "Create", "ChangeWidth", "ChangeHeight", "Delete", "TopDownMovementBehavior::SimulateLeftKey", "TopDownMovementBehavior::SimulateRightKey", "TopDownMovementBehavior::SimulateUpKey", "TopDownMovementBehavior::SimulateDownKey", "PlatformBehavior::SimulateRightKey", "PlatformBehavior::SimulateLeftKey", "PlatformBehavior::MaxSpeed", "PlatformBehavior::IgnoreDefaultControls", "PlatformBehavior::ChangePlatformType", "SetBooleanObjectVariable", "SetObjectVariableAsBoolean", "SeparateFromObjects", "SetStringObjectVariable", "SetNumberObjectVariable", "ModVarObjet"]):
                jfall4 = true
                break
            break
        if jexc_pending[0] and JThrowable.pending != null: return
        if J.s_startsWith_1(type, "PrimitiveDrawing::"):
            var jcN170715 = J.s_length_0("PrimitiveDrawing::")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN170698 = J.s_substring_1(type, jcN170715)
            if jexc_pending[0] and JThrowable.pending != null: return
            draw_2(jcN170698, parameters)
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN170761 = J.s_equals_1(type, "Montre")
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((((jcN170761 or J.s_equals_1(type, "Cache")) or J.s_equals_1(type, "Show")) or J.s_equals_1(type, "Hide"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jrN170883 = parameters[0]
            var jcN170871 = target_1(jrN170883)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN170907 = J.s_equals_1(type, "Montre")
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN170871.setVisible_1((jcN170907 or J.s_equals_1(type, "Show")))
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var separator = J.s_lastIndexOf_1(type, "::")
        if jexc_pending[0] and JThrowable.pending != null: return
        if (separator > 0):
            var member = J.s_substring_1(type, (((int(separator + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((J.s_startsWith_1(member, "SetProperty") and (J.jlen(parameters) == 3))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN171207 = self.arguments.getOrDefault_2(parameters[1], parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                var behavior = J.jstr(jcN171207)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN171334 = J.s_length_0("SetProperty")
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN171317 = J.s_substring_1(member, jcN171334)
                if jexc_pending[0] and JThrowable.pending != null: return
                var path = propertyPath_2(behavior, jcN171317)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN171408 = parameters[0]
                var jcN171396 = target_1(jrN171408)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN171435 = truth_1(parameters[2])
                if jexc_pending[0] and JThrowable.pending != null: return
                self.variables.set_3(jcN171396.gdObject, path, jcN171435)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((J.s_startsWith_1(member, "SetProperty") and (J.jlen(parameters) == 4))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN171570 = self.arguments.getOrDefault_2(parameters[1], parameters[1])
                if jexc_pending[0] and JThrowable.pending != null: return
                var behavior = J.jstr(jcN171570)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN171697 = J.s_length_0("SetProperty")
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN171680 = J.s_substring_1(member, jcN171697)
                if jexc_pending[0] and JThrowable.pending != null: return
                var path = propertyPath_2(behavior, jcN171680)
                if jexc_pending[0] and JThrowable.pending != null: return
                var owner = target_1(parameters[0]).gdObject
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((self.variables.get_2(owner, path) is String)) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN171971 = text_1(parameters[3])
                    if jexc_pending[0] and JThrowable.pending != null: return
                    self.variables.set_3(owner, path, jcN171971)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                else:
                    assign_4(owner, path, parameters[2], parameters[3])
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if (((J.jlen(parameters) >= 4) and J.s_equals_1(parameters[2], "="))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN172124 = J.s_replace_2(type, "::", "__")
                if jexc_pending[0] and JThrowable.pending != null: return
                var node = jouter.game_pGDExtensionExpression.extensionNode_2((J.jstrs(jcN172124) + J.jstrs("GDNode")), self.registry_pFrame)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN172223 = parameters[0]
                var jcN172211 = target_1(jrN172223)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN172241 = parameters[1]
                var jcN172274 = number_1(parameters[3])
                if jexc_pending[0] and JThrowable.pending != null: return
                var objects = [self, jcN172211, jrN172241, Double.valueOf_1(jcN172274)]
                if jexc_pending[0] and JThrowable.pending != null: return
                node.processExtensionParams_4(objects, J.jnewarray(4, 0), J.jnewarray(4, 0), J.jnewarray(4, 0.0))
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if J.s_startsWith_1(type, (J.jstrs(self.extension) + J.jstrs("::"))):
            dispatch_2(type, parameters)
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        JThrowable.jraise(UnsupportedOperationException.new().jinit_UnsupportedOperationException_1((J.jstrs("Extension action ") + J.jstrs(type))))
        return
    
    func setResult_1(expression):
        var jcN172679 = number_1(expression)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.result_pFrame = jcN172679
        if jexc_pending[0] and JThrowable.pending != null: return

