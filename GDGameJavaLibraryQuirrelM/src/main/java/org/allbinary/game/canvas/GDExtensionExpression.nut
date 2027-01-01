// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#allow-switch-statement

// Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
::GDExtensionExpression <- class(::GDNode) {
    static jclassname = "GDExtensionExpression";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    game = null;
    registry = null;
    names = null;
    result = null;

    function initFields_GDExtensionExpression() {
        ;
        ;
        ;
        this.result = 0;
    }
    

    function jinit_GDExtensionExpression_4(id, game, registry, names) {
        ::GDNode.jinit_GDNode_1.call(this, id);
        this.initFields_GDExtensionExpression();
        this.game = game;
        this.names = names;
        this.registry = registry;
        return this;
    }
    

    function processExtensionParams_4(objects, ints, longs, floats) {
        local frame = ::GDExtensionExpression_Frame().jinit_GDExtensionExpression_Frame_3(::GDSceneGlobals.current_0(), this.game, this.registry);
        if ((((objects != null) && (objects.len() > 0)) && ::jinstanceof(objects[0], "HashMap"))) {
            foreach (entry in ::jforeach((objects[0]).entrySet_0())) {
                if (::jinstanceof(entry.getValue_0(), "GDGameLayer")) {
                    frame.bind_2(::String.valueOf_1(entry.getKey_0()), entry.getValue_0());
                }
            }
        }
        for (local i = 1; (i < this.names.len()); i++) {
            if ((((objects != null) && (i < objects.len())) && (objects[i] != null))) {
                frame.bind_2(this.names[i], objects[i]);
            } else if (((ints != null) && (i < ints.len()))) {
                frame.bind_2(this.names[i], ints[i]);
            }
        }
        try {
            if ((((objects != null) && (objects.len() > 0)) && ::jinstanceof(objects[0], ""))) {
                foreach (entry in ::jforeach(objects[0])) {
                    frame.defaultValue_3(entry[0], entry[1], entry[2]);
                }
            }
            this.evaluate_1(frame);
            this.result = (frame.hasReturn ? frame.returned : ::Double.valueOf_1(frame.result));
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local problem = jcaught0;
            throw ::IllegalStateException().jinit_IllegalStateException_1(problem);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function applyTo_3(caller, layer, defaults) {
        local args = ::jnewarray(this.names.len(), null);
        args[0] = defaults;
        args[1] = layer;
        args[2] = caller.p_1(1);
        for (local i = 3; (i < args.len()); i++) {
            local argument = caller.p_1(::jint(i - 1));
            if (this.numericParameter_1(i)) {
                args[i] = ::Double.valueOf_1(caller.n_1(::jint(i - 1)));
            } else {
                args[i] = argument;
            }
        }
        this.processExtensionParams_4(args, ::jnewarray(args.len(), 0), ::jnewarray(args.len(), 0), ::jnewarray(args.len(), 0.0));
    }
    

    function processBehavior_6(scene, params, types, index, picks, factories) {
        local frame = ::GDExtensionExpression_Frame().jinit_GDExtensionExpression_Frame_3(scene, this.game, this.registry);
        local layers = ::ArrayList().jinit_ArrayList_0();
        frame.context = picks;
        frame.collect_2(params[0], layers);
        for (local i = 0; (i < layers.size_0()); i++) {
            local layer = layers.get_1(i);
            if (((index >= 0) && (i != index))) {
                continue;
            }
            if ((((picks.len() > 0) && !::GDExtensionExpression.contains_2(picks, layer)) && ::GDExtensionExpression.hasSelection_2(picks, layers))) {
                continue;
            }
            local args = ::jnewarray(this.names.len(), null);
            args[1] = layer;
            for (local p = 1; ((p < types.len()) && (p < params.len())); p++) {
                if ((((::jcall("objectListOrEmptyIfJustDeclared", "equals_1", types[p]) || ::jcall("objectList", "equals_1", types[p]))) && (factories.len() > 0))) {
                    args[::jint(p + 1)] = factories[0];
                } else if (::jcall("expression", "equals_1", types[p])) {
                    args[::jint(p + 1)] = ::Double.valueOf_1(frame.number_1(params[p]));
                } else {
                    args[::jint(p + 1)] = frame.text_1(params[p]);
                }
            }
            if ((((args.len() == ::jint(types.len() + 2)) && ::jcall("Value", "equals_1", this.names[::jint(this.names.len() - 1)])) && (params.len() > types.len()))) {
                local valueIndex = (::jcall("=", "equals_1", params[::jint(types.len() - 1)]) ? types.len() : ::jint(types.len() + 1));
                if ((valueIndex < params.len())) {
                    { let jix1 = ::jint(args.len() - 1); args[jix1] = frame.number_1(params[valueIndex]) };
                }
            }
            this.processExtensionParams_4(args, ::jnewarray(args.len(), 0), ::jnewarray(args.len(), 0), ::jnewarray(args.len(), 0.0));
        }
        return true;
    }
    

    function contains_2(picks, layer) {
        foreach (picked in ::jforeach(picks)) {
            if ((picked == layer)) {
                return true;
            }
        }
        return false;
    }
    

    function hasSelection_2(picks, layers) {
        foreach (picked in ::jforeach(picks)) {
            if (::jcall(layers, "contains_1", picked)) {
                return true;
            }
        }
        return false;
    }
    

    function initializeBehavior_3(layers, behavior, defaults) {
        local variables = ::GDSceneGlobals.current_0().instructions.variables;
        local initialized = (("__behavior." + behavior) + ".__initialized");
        for (local i = 0; (i < layers.size_0()); i++) {
            local layer = layers.get_1(i);
            if (variables.has_2(layer.gdObject, initialized)) {
                continue;
            }
            local parameters = [defaults, layer, behavior];
            this.processExtensionParams_4(parameters, ::jnewarray(3, 0), ::jnewarray(3, 0), ::jnewarray(3, 0.0));
            variables.set_3(layer.gdObject, initialized, true);
        }
    }
    

    function stepBehavior_3(layers, behavior, defaults) {
        for (local i = 0; (i < layers.size_0()); i++) {
            local layer = layers.get_1(i);
            if (!::GDSceneGlobals.current_0().instructions.enabled_2(layer, behavior)) {
                continue;
            }
            local parameters = [defaults, layer, behavior];
            this.processExtensionParams_4(parameters, ::jnewarray(3, 0), ::jnewarray(3, 0), ::jnewarray(3, 0.0));
        }
    }
    

    function operatorGetter_0() {
        return "";
    }
    

    function numericParameter_1(position) {
        return false;
    }
    

    function evaluate_1(frame) {
        throw ::UnsupportedOperationException().jinit_UnsupportedOperationException_1("Missing expression body");
    }
    

    function getReturnValue_0() {
        return this.result;
    }
}

::GDExtensionExpression_Frame <- class(::GDInstructionOperands) {
    static jclassname = "GDExtensionExpression_Frame";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    groups = null;
    factories = null;
    iterationCount = 0;
    result = 0.0;
    returned = null;
    hasReturn = false;
    receiverDeleted = false;
    registry = null;
    extension = null;
    behaviorType = null;
    opacity = 0;
    outlineOpacity = 0;
    outlineWidth = 0;
    fillColor = null;
    outlineColor = null;

    function initFields_GDExtensionExpression_Frame() {
            this.groups = ::HashMap().jinit_HashMap_0();
            this.factories = ::HashMap().jinit_HashMap_0();
            ;
            ;
            this.returned = 0;
            ;
            ;
            ;
            this.extension = "";
            this.behaviorType = "";
            this.opacity = 255;
            this.outlineOpacity = 255;
            ;
            this.fillColor = "255;255;255";
            this.outlineColor = "0;0;0";
    }
        

        function canContinue_0() {
            if (((++this.iterationCount == 2147483648 ? (this.iterationCount -= 4294967296) : this.iterationCount) > 1000000)) {
                throw ::IllegalStateException().jinit_IllegalStateException_1("Extension loop did not finish");
            }
            return true;
        }
        

        function repetitions_1(expression) {
            return ::Math.max_2(0, ::jd2i(this.number_1(expression)));
        }
        

        function indexedPath_1(path) {
            local start = ::jcall(path, "indexOf_1", '[');
            if ((start < 0)) {
                return path;
            }
            local result = ::StringBuilder().jinit_StringBuilder_1(::jcall(path, "substring_2", 0, start));
            while ((start >= 0)) {
                local end = ::jcall(path, "indexOf_2", ']', ::jint(start + 1));
                if ((end < 0)) {
                    throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(path);
                }
                local key = ::jcall(path, "substring_2", ::jint(start + 1), end);
                if (::jcall(key, "contains_1", "GetArgumentAsString(")) {
                    result.append_1(::jcharstr(('.').tochar())).append_1(this.text_1(key));
                } else if (::jinstanceof(this.arguments.get_1(key), "String")) {
                    result.append_1(::jcharstr(('.').tochar())).append_1(this.arguments.get_1(key));
                } else {
                    result.append_1(::jcharstr(('.').tochar())).append_1(::jd2i(this.number_1(key)));
                }
                start = ::jcall(path, "indexOf_2", '[', ::jint(end + 1));
                result.append_3(path, ::jint(end + 1), ((start < 0) ? ::jcall(path, "length_0") : start));
            }
            return ::jcall(result, "toString_0");
        }
        

        function jinit_GDExtensionExpression_Frame_3(scene, game, registry) {
            ::GDInstructionOperands.jinit_GDInstructionOperands_2.call(this, scene, game);
            this.initFields_GDExtensionExpression_Frame();
            this.registry = registry;
            return this;
        }
        

        function bind_2(name, value) {
            local layers = ::ArrayList().jinit_ArrayList_0();
            if (::jinstanceof(value, "GDExtensionObjectList")) {
                local factory = value;
                this.factories.put_2(name, factory);
                this.bind_2(name, factory.instances);
                return;
            }
            if (::jinstanceof(value, "BasicArrayList")) {
                local group = value;
                for (local i = 0; (i < group.size_0()); i++) {
                    layers.add_1(group.get_1(i));
                }
            } else if (::jinstanceof(value, "")) {
                foreach (layer in ::jforeach(value)) {
                    if ((layer != null)) {
                        layers.add_1(layer);
                    }
                }
            } else if (::jinstanceof(value, "GDGameLayer")) {
                layers.add_1(value);
            } else {
                this.arguments.put_2(name, value);
                return;
            }
            this.groups.put_2(name, layers);
            if (!::jcall(layers, "isEmpty_0")) {
                this.select_2(name, layers.get_1(0));
            }
        }
        

        function layers_1(name) {
            if (!this.groups.containsKey_1(name)) {
                throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("No object argument " + name));
            }
            return this.groups.get_1(name);
        }
        

        function snapshot_1(name) {
            return ::ArrayList().jinit_ArrayList_1(this.layers_1(name));
        }
        

        function select_2(name, layer) {
            this.arguments.put_2(name, layer);
        }
        

        function collect_2(name, list) {
            if (this.groups.containsKey_1(name)) {
                list.clear_0();
                if (::jinstanceof(this.arguments.get_1(name), "GDGameLayer")) {
                    list.add_1(this.arguments.get_1(name));
                }
            } else {
                ::GDInstructionOperands.collect_2.call(this, name, list);
            }
        }
        

        function countInstances_2(name, picked) {
            if (this.groups.containsKey_1(name)) {
                return this.groups.get_1(name).size_0();
            }
            return ::GDInstructionOperands.countInstances_2.call(this, name, picked);
        }
        

        function childKeys_1(source) {
            local keys = ::ArrayList().jinit_ArrayList_0();
            local container = this.variables.get_2(this.scene, source);
            if (::jinstanceof(container, "Map")) {
                foreach (key in ::jforeach((container).keySet_0())) {
                    keys.add_1(::String.valueOf_1(key));
                }
            } else if (::jgetclass(container).isArray_0()) {
                for (local i = 0; (i < ::Array.getLength_1(container)); i++) {
                    keys.add_1(::Integer.toString_1(i));
                }
            }
            return keys;
        }
        

        function bindChild_4(source, key, keyName, valueName) {
            local container = this.variables.get_2(this.scene, source);
            local child = (::jinstanceof(container, "Map") ? (container).get_1(key) : ::Array.get_2(container, ::Integer.parseInt_1(key)));
            if (!::jcall(keyName, "isEmpty_0")) {
                this.arguments.put_2(keyName, key);
            }
            if (!::jcall(valueName, "isEmpty_0")) {
                this.arguments.put_2(valueName, child);
            }
        }
        

        function animateClones_0() {
            local source = this.target_1("Object");
            if (source.isDestroyed_0()) {
                return;
            }
            local shadows = this.state.shadows.get_1(source);
            if ((shadows == null)) {
                shadows = ::GDShadowClones().jinit_GDShadowClones_1(source);
                this.state.shadows.put_2(source, shadows);
            }
            shadows.animate_14(this.state, this.factories.get_1("Clone"), ::jd2i(this.number_1("ClonesCount")), ::jd2i(this.number_1("FramesGap")), this.number_1("OpacityStart"), this.number_1("OpacityEnd"), this.number_1("ScaleEnd"), ::jcall(true, "equals_1", this.behaviorField_1("MatchScaleX")), ::jcall(true, "equals_1", this.behaviorField_1("MatchScaleY")), ::jcall(true, "equals_1", this.behaviorField_1("MatchAngle")), ::jcall(true, "equals_1", this.behaviorField_1("MatchAnimation")), ::jcall(true, "equals_1", this.behaviorField_1("MatchAnimationFrame")), ::jcall(true, "equals_1", this.behaviorField_1("MatchHorizontalFlip")), ::jcall(true, "equals_1", this.behaviorField_1("MatchVerticalFlip")));
        }
        

        function snapPointyGrid_0() {
            local width = this.number_1("CellWidth");
            local height = this.number_1("CellHeight");
            if (((width <= 0.0) || (height <= 0.0))) {
                return;
            }
            local offsetX = this.number_1("OffsetX");
            local offsetY = this.number_1("OffsetY");
            foreach (layer in ::jforeach(this.layers_1("Object"))) {
                local z = ::jfdiv(((((layer.gdObject.Y_0()).tofloat() - offsetY)) * 4.0), ((3.0 * height)));
                local x = ((width != 0 ? (((layer.gdObject.X_0()).tofloat() - offsetX)) / width : ::jfdiv((((layer.gdObject.X_0()).tofloat() - offsetX)), width)) - (0.5 * z));
                local y = (-x - z);
                local column = ::Math.floor_1((x + 0.5));
                local row = ::Math.floor_1((z + 0.5));
                local diagonal = ::Math.floor_1((y + 0.5));
                local dx = ::Math.abs_1((column - x));
                local dy = ::Math.abs_1((diagonal - y));
                local dz = ::Math.abs_1((row - z));
                if (((dx > dy) && (dx > dz))) {
                    column = (-diagonal - row);
                } else if ((dy <= dz)) {
                    row = (-column - diagonal);
                }
                local px = ::jint(::Math.round_1(((((column + (row * 0.5))) * width) + offsetX)));
                local py = ::jint(::Math.round_1((((row * 0.75) * height) + offsetY)));
                layer.setPosition_3(px, py, layer.getZP_0());
                layer.updateGDObject_1(0);
            }
        }
        

        function setNoiseFrequency_0() {
            local name = ((this.extension + "/") + ::jstr(this.arguments.get_1("Name")));
            this.state.noiseFrequencies.put_2(name, ::Double.parseDouble_1(::String.valueOf_1(this.arguments.get_1("Frequency"))));
        }
        

        function readNoiseFrequency_0() {
            local name = ((this.extension + "/") + ::jstr(this.arguments.get_1("Name")));
            this.result = this.state.noiseFrequencies.getOrDefault_2(name, 0.0);
        }
        

        function assign_3(path, op, source) {
            this.assign_4(this.scene, this.indexedPath_1(path), op, source);
        }
        

        function assign_4(owner, path, op, source) {
            local right = this.number_1(source);
            if (::jcall("=", "equals_1", op)) {
                this.variables.set_3(owner, path, right);
                return;
            }
            local left = (this.variables.has_2(owner, path) ? ::jcall((this.variables.get_2(owner, path)), "doubleValue_0") : 0);
            switch (op) {
            case "+":
                    this.variables.set_3(owner, path, (left + right));
                    break;
            case "-":
                    this.variables.set_3(owner, path, (left - right));
                    break;
            case "*":
                    this.variables.set_3(owner, path, (left * right));
                    break;
            case "/":
                    this.variables.set_3(owner, path, (right != 0 ? left / right : ::jfdiv(left, right)));
                    break;
            default:
                    throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Assignment " + op));
            }
        }
        

        function firstStep_1(event) {
            local layer = this.target_1("Object");
            local key = this.propertyPath_2(::String.valueOf_1(this.arguments.get_1("Behavior")), ("firstStep" + event));
            if (this.variables.has_2(layer.gdObject, key)) {
                return false;
            }
            this.variables.set_3(layer.gdObject, key, true);
            return true;
        }
        

        function timerSeconds_1(params) {
            return this.state.objectSeconds_2(this.target_1(params[0]), this.text_1(params[1]));
        }
        

        function dispatch_2(type_, parameters) {
            local function_ = this.game.extensionNode_2((::jcall(type_, "replace_2", "::", "__") + "GDNode"), this.registry);
            local callerSlot = (((::jinstanceof(function_, "GDExtensionExpression") && (::jcall(type_, "indexOf_1", "::") == ::jcall(type_, "lastIndexOf_1", "::"))) && (parameters.len() > (function_).names.len())) && ::jinstanceof(this.arguments.get_1(parameters[0]), "GDGameLayer"));
            local start = (((parameters.len() > 0) && ((::jcall(parameters[0], "isEmpty_0") || callerSlot))) ? 1 : 0);
            local args = ::jnewarray(::jint(parameters.len() + 1), null);
            for (local i = start; (i < parameters.len()); i++) {
                local token = parameters[i];
                local dot = ::jcall(token, "indexOf_1", '.');
                if (this.factories.containsKey_1(token)) {
                    args[::jint(::jint(i - start) + 1)] = this.factories.get_1(token);
                } else if (((dot > 0) && ::jinstanceof(this.arguments.get_1(::jcall(token, "substring_2", 0, dot)), "Map"))) {
                    args[::jint(::jint(i - start) + 1)] = this.variables.get_2(this.arguments.get_1(::jcall(token, "substring_2", 0, dot)), ::jcall(token, "substring_1", ::jint(dot + 1)));
                } else if (this.arguments.containsKey_1(token)) {
                    args[::jint(::jint(i - start) + 1)] = this.arguments.get_1(token);
                } else if (((::jinstanceof(function_, "GDExtensionExpression") && (function_).numericParameter_1(::jint(::jint(i - start) + 1))) && !::jcall(token, "isEmpty_0"))) {
                    args[::jint(::jint(i - start) + 1)] = this.number_1(token);
                } else if (::jcall(token, "contains_1", "::")) {
                    args[::jint(::jint(i - start) + 1)] = this.property_1(::jcall(token, "replace_2", "::this.gdUtil.", "::"));
                } else {
                    args[::jint(::jint(i - start) + 1)] = this.text_1(token);
                }
            }
            if (::jinstanceof(function_, "GDExtensionExpression")) {
                local action = function_;
                local getterName = action.operatorGetter_0();
                if (((!::jcall(getterName, "isEmpty_0") && (args.len() > 2)) && (parameters.len() >= ::jint(start + 2)))) {
                    local operator = parameters[start];
                    local operand = this.number_1(parameters[::jint(start + 1)]);
                    local target = ::jint(action.names.len() - 1);
                    ::System.arraycopy_5(args, 3, args, 1, ::jint(target - 1));
                    local value = operand;
                    if (!::jcall("=", "equals_1", operator)) {
                        local getter = this.game.extensionNode_2(getterName, this.registry);
                        getter.processExtensionParams_4(args, ::jnewarray(args.len(), 0), ::jnewarray(args.len(), 0), ::jnewarray(args.len(), 0.0));
                        local previous = ::jcall((getter.getReturnValue_0()), "doubleValue_0");
                        switch (operator) {
                        case "+":
                                value = (previous + operand);
                                break;
                        case "-":
                                value = (previous - operand);
                                break;
                        case "*":
                                value = (previous * operand);
                                break;
                        case "/":
                                value = (operand != 0 ? previous / operand : ::jfdiv(previous, operand));
                                break;
                        default:
                                throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Unsupported operator " + operator));
                        }
                    }
                    args[target] = value;
                }
            }
            function_.processExtensionParams_4(args, ::jnewarray(args.len(), 0), ::jnewarray(args.len(), 0), ::jnewarray(args.len(), 0.0));
            return function_.getReturnValue_0();
        }
        

        function condition_3(type_, inverted, parameters) {
            if (this.receiverDeleted) {
                return false;
            }
            if (::jcall(type_, "startsWith_1", "PlayingCard::PlayingCard::Check")) {
                return (inverted != this.checkCard_4(this.target_1(parameters[0]), type_, ::String.valueOf_1(this.arguments.getOrDefault_2(parameters[1], parameters[1])), parameters[2]));
            }
            if (::jcall("GlobalVolume", "equals_1", type_)) {
                return (inverted != ::GDInstructionOperands.compare_3(this.game.masterVolume_0(), parameters[1], this.number_1(parameters[2])));
            }
            if ((::jcall("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked", "equals_1", type_) || ::jcall("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked", "equals_1", type_))) {
                return (inverted != this.state.justSwitched_2(this.target_1(parameters[0]), ::jcall(type_, "endsWith_1", "BeenChecked")));
            }
            if (::jcall("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered", "equals_1", type_)) {
                local button = this.target_1(parameters[0]);
                return (inverted != ((button.isVisible_0() && this.state.hovered_3(button, this.util.MouseX_0(), this.util.MouseY_0()))));
            }
            if (::jcall("ObjectTimer", "equals_1", type_)) {
                return (inverted != ((this.timerSeconds_1(parameters) > this.number_1(parameters[2]))));
            }
            if (::jcall("CompareObjectTimer", "equals_1", type_)) {
                return (inverted != ::GDInstructionOperands.compare_3(this.timerSeconds_1(parameters), parameters[2], this.number_1(parameters[3])));
            }
            switch (type_) {
            case "VarGlobal":
                    return (inverted != ::GDInstructionOperands.compare_3(this.numericVariable_2(this.game, this.indexedPath_1(parameters[0])), parameters[1], this.number_1(parameters[2])));
            case "NumberVariable":
            case "BuiltinCommonInstructions::CompareNumbers":
                    return (inverted != ::GDInstructionOperands.compare_3(this.number_1(parameters[0]), parameters[1], this.number_1(parameters[2])));
            case "BehaviorActivated":
                    return (inverted != this.state.enabled_2(this.target_1(parameters[0]), ::String.valueOf_1(this.arguments.getOrDefault_2(parameters[1], parameters[1]))));
            case "Speed":
            case "Vitesse":
                    return (inverted != ::GDInstructionOperands.compare_3(this.state.eventForces.speed_1(this.target_1(parameters[0])), parameters[1], this.number_1(parameters[2])));
            case "MouseButtonPressed":
                    return (inverted != this.state.pointerDown_0());
            case "IsCursorOnObject":
                    return (inverted != this.state.hovered_3(this.target_1(parameters[0]), this.util.MouseX_0(), this.util.MouseY_0()));
            case "CompareObjectText":
            case "TextObject::String":
                    return (inverted != ::GDInstructionOperands.compare_3(::jcall(this.target_1(parameters[0]).Text_0(), "compareTo_1", this.text_1(parameters[2])), parameters[1], 0));
            case "VarObjet":
                    local layer = this.target_1(parameters[0]);
                    local path = this.indexedPath_1(parameters[1]);
                    local current = (this.variables.has_2(layer.gdObject, path) ? this.variables.get_2(layer.gdObject, path) : 0);
                    local numericText = ::jcall(::String.valueOf_1(current), "trim_0");
                    local number = (::jcall(numericText, "isEmpty_0") ? 0 : ::Double.parseDouble_1(numericText));
                    return (inverted != ::GDInstructionOperands.compare_3(number, parameters[2], this.number_1(parameters[3])));
            case "VariableChildExists2":
                    if (this.arguments.containsKey_1(parameters[0])) {
                        return (inverted != this.variables.has_2(this.arguments.get_1(parameters[0]), this.text_1(parameters[1])));
                    }
                    break;
            case "BooleanVariable":
                    if (::jcall(parameters[0], "contains_1", "[")) {
                        return (inverted != ((::jcall(true, "equals_1", this.variables.get_2(this.scene, this.indexedPath_1(parameters[0]))) == this.truth_1(parameters[1]))));
                    }
                    if (this.arguments.containsKey_1(parameters[0])) {
                        return (inverted != ((this.truth_1(::String.valueOf_1(this.arguments.get_1(parameters[0]))) == this.truth_1(parameters[1]))));
                    }
                    if (this.hasBehaviorField_1(parameters[0])) {
                        return (inverted != ((::jcall(true, "equals_1", this.behaviorField_1(parameters[0])) == this.truth_1(parameters[1]))));
                    }
                    break;
            case "StringVariable":
                    if ((this.arguments.containsKey_1(parameters[0]) || this.hasBehaviorField_1(parameters[0]))) {
                        local source = (this.arguments.containsKey_1(parameters[0]) ? this.arguments.get_1(parameters[0]) : this.behaviorField_1(parameters[0]));
                        return (inverted != ::GDInstructionOperands.compare_3(::jcall(::String.valueOf_1(source), "compareTo_1", this.text_1(parameters[2])), parameters[1], 0));
                    }
                    break;
            case "CompareArgumentAsString":
                    local argument = ::String.valueOf_1(this.arguments.getOrDefault_2(this.text_1(parameters[0]), ""));
                    return (inverted != ::GDInstructionOperands.compare_3(::jcall(argument, "compareTo_1", this.text_1(parameters[2])), parameters[1], 0));
            case "TiledSpriteObject::Opacity":
                    return (inverted != ::GDInstructionOperands.compare_3(this.target_1(parameters[0]).gdObject.opacity, parameters[1], this.number_1(parameters[2])));
            case "SceneVariableAsBoolean":
                    return (inverted != ((::jcall(true, "equals_1", this.variables.get_2(this.scene, parameters[0])) == this.truth_1(parameters[1]))));
            case "DepartScene":
                    return (inverted != this.state.sceneStarted);
            case "KeyFromTextPressed":
                    return (inverted != this.state.held_1(this.text_1(parameters[1])));
            case "KeyFromTextReleased":
                    return (inverted != this.state.justReleased_1(this.text_1(parameters[1])));
            case "CollisionNP":
                    return (inverted != this.collides_2(parameters[0], parameters[1]));
            case "FlippableCapability::FlippableBehavior::FlippedY":
            case "FlippedY":
                    return (inverted != ((this.target_1(parameters[0]).gdObject.scaleY < 0.0)));
            case "FlippableCapability::FlippableBehavior::FlippedX":
            case "FlippedX":
                    return (inverted != ((this.target_1(parameters[0]).gdObject.scaleX < 0.0)));
            case "Distance":
                    local dx = (this.number_1((parameters[0] + ".CenterX()")) - this.number_1((parameters[1] + ".CenterX()")));
                    local dy = (this.number_1((parameters[0] + ".CenterY()")) - this.number_1((parameters[1] + ".CenterY()")));
                    return (inverted != ((::Math.hypot_2(dx, dy) <= this.number_1(parameters[2]))));
            case "ObjectVariableAsBoolean":
                    local flag = this.variables.get_2(this.target_1(parameters[0]).gdObject, parameters[1]);
                    return (inverted != ((::jcall(true, "equals_1", flag) == this.truth_1(parameters[2]))));
            case "PosX":
            case "PosY":
                    local position = this.number_1((((parameters[0] + ".") + ::jcall(type_, "substring_1", 3)) + "()"));
                    return (inverted != ::GDInstructionOperands.compare_3(position, parameters[1], this.number_1(parameters[2])));
            case "BoundingBoxCenterX":
            case "BoundingBoxLeft":
            case "BoundingBoxRight":
            case "BoundingBoxCenterY":
            case "BoundingBoxTop":
            case "BoundingBoxBottom":
                    return (inverted != ::GDInstructionOperands.compare_3(::GDInstructionOperands.property_2(this.target_1(parameters[0]).gdObject, type_), parameters[1], this.number_1(parameters[2])));
            case "PickedInstancesCount":
                    return (inverted != ::GDInstructionOperands.compare_3(this.layers_1(parameters[0]).size_0(), parameters[1], this.number_1(parameters[2])));
            case "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle":
                    return (inverted != this.scene.instructions.platforms.moving_1(this.target_1(parameters[0])));
            case "PlatformBehavior::CanJump":
                    return (inverted != this.state.platforms.canJump_1(this.target_1(parameters[0])));
            case "PlatformBehavior::IsJumping":
                    return (inverted != this.state.platforms.jumping_1(this.target_1(parameters[0])));
            case "GetArgumentAsBoolean":
                    return (inverted != this.truth_1(::String.valueOf_1(this.arguments.get_1(::GDInstructionOperands.unquote_1(parameters[0])))));
            default:
                    break;
            }
            if (::jcall(type_, "equals_1", "LayerVisible")) {
                local layer = this.target_1("Object");
                return (inverted != ((layer.isVisible_0() && ::jcall(layer.gdObject.gdLayerName, "equals_1", this.text_1(parameters[1])))));
            }
            if (::jcall(type_, "equals_1", "Visible")) {
                return (inverted != this.target_1(parameters[0]).isVisible_0());
            }
            if ((::jcall(type_, "equals_1", "SourisX") || ::jcall(type_, "equals_1", "SourisY"))) {
                local layer = this.text_1(parameters[3]);
                local coordinate = ((::jcall(type_, "equals_1", "SourisX") ? ::jint(this.util.MouseX_0() + this.state.cameraLeft_1(layer)) : ::jint(this.util.MouseY_0() + this.state.cameraTop_1(layer)))).tofloat();
                return (inverted != ::GDInstructionOperands.compare_3(coordinate, parameters[1], this.number_1(parameters[2])));
            }
            if (::jcall(type_, "equals_1", "SourisBouton")) {
                return (inverted != this.state.touchStarted);
            }
            if (::jcall(type_, "equals_1", "Egal")) {
                return (inverted != ::GDInstructionOperands.compare_3(this.number_1(parameters[0]), parameters[1], this.number_1(parameters[2])));
            }
            local property = ::jcall(type_, "lastIndexOf_1", "::Property");
            if ((property > 0)) {
                local name = this.propertyPath_2(::String.valueOf_1(this.arguments.get_1(parameters[1])), ::jcall(type_, "substring_1", ::jint(property + 10)));
                local value = this.variables.get_2(this.target_1(parameters[0]).gdObject, name);
                if ((parameters.len() == 2)) {
                    return (inverted != ::jcall(true, "equals_1", value));
                }
                if (::jinstanceof(value, "String")) {
                    return (inverted != ::GDInstructionOperands.compare_3(::jcall((value), "compareTo_1", this.text_1(parameters[3])), parameters[2], 0));
                }
                return (inverted != ::GDInstructionOperands.compare_3(::jcall((value), "doubleValue_0"), parameters[2], this.number_1(parameters[3])));
            }
            if (::jcall(type_, "startsWith_1", (this.extension + "::"))) {
                return (inverted != ::jcall(true, "equals_1", this.dispatch_2(type_, parameters)));
            }
            if (::jcall("VarScene", "equals_1", type_)) {
                if (::jcall(parameters[0], "endsWith_1", "]")) {
                    return (inverted != ::GDInstructionOperands.compare_3(this.number_1(parameters[0]), parameters[1], this.number_1(parameters[2])));
                }
                local path = this.indexedPath_1(parameters[0]);
                local left = (this.variables.has_2(this.scene, path) ? this.variables.get_2(this.scene, path) : 0);
                return (inverted != ::GDInstructionOperands.compare_3(::jcall((left), "doubleValue_0"), parameters[1], this.number_1(parameters[2])));
            }
            if (::jcall("Angle", "equals_1", type_)) {
                local layer = this.arguments.get_1(parameters[0]);
                return (inverted != ::GDInstructionOperands.compare_3(layer.gdObject.Angle_0(), parameters[1], this.number_1(parameters[2])));
            }
            local instruction = ::GDInstruction().jinit_GDInstruction_6(this.scene, this.game, ::jnewarray(0, null), type_, inverted, parameters);
            instruction.arguments.putAll_1(this.arguments);
            return instruction.execute_0();
        }
        

        function truth_1(value) {
            return ((::jcall("true", "equalsIgnoreCase_1", value) || ::jcall("yes", "equalsIgnoreCase_1", value)) || ::jcall("1", "equals_1", value));
        }
        

        function overlap_2(a, b) {
            return (((((a != b) && (a.gdObject.X_0() < b.gdObject.X2_0())) && (a.gdObject.X2_0() > b.gdObject.X_0())) && (a.gdObject.Y_0() < b.gdObject.Y2_0())) && (a.gdObject.Y2_0() > b.gdObject.Y_0()));
        }
        

        function collides_2(first, second) {
            if (!this.arguments.containsKey_1(first)) {
                return false;
            }
            local a = this.target_1(first);
            foreach (b in ::jforeach(this.layers_1(second))) {
                if (this.overlap_2(a, b)) {
                    return true;
                }
            }
            return false;
        }
        

        function separate_2(a, b) {
            if (!this.overlap_2(a, b)) {
                return;
            }
            local left = ::jint(b.gdObject.X_0() - a.gdObject.X2_0());
            local right = ::jint(b.gdObject.X2_0() - a.gdObject.X_0());
            local top = ::jint(b.gdObject.Y_0() - a.gdObject.Y2_0());
            local bottom = ::jint(b.gdObject.Y2_0() - a.gdObject.Y_0());
            local dx = ((::Math.abs_1(left) < ::Math.abs_1(right)) ? left : right);
            local dy = ((::Math.abs_1(top) < ::Math.abs_1(bottom)) ? top : bottom);
            local horizontal = (::Math.abs_1(dx) < ::Math.abs_1(dy));
            a.setPosition_3(::jint(a.gdObject.X_0() + ((horizontal ? dx : 0))), ::jint(a.gdObject.Y_0() + ((horizontal ? 0 : dy))), a.getZP_0());
            a.updateGDObject_1(0);
        }
        

        function target_1(name) {
            local value = this.arguments.get_1(name);
            if (!(::jinstanceof(value, "GDGameLayer"))) {
                throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Missing object " + name));
            }
            return value;
        }
        

        function propertyPath_2(behavior, property) {
            return ((("__behavior." + behavior) + ".") + property);
        }
        

        function defaultValue_3(key, type_, value) {
            local path = this.propertyPath_2(::String.valueOf_1(this.arguments.get_1("Behavior")), key);
            local owner = this.target_1("Object");
            if (!this.variables.has_2(owner.gdObject, path)) {
                local initial = null;
                if (::jcall(type_, "equals_1", "Number")) {
                    initial = (::jcall(value, "isEmpty_0") ? 0.0 : ::Double.parseDouble_1(::jcall(value, "replace_2", ',', '.')));
                } else if (::jcall(type_, "equals_1", "Boolean")) {
                    initial = ::Boolean.valueOf_1(value);
                } else {
                    initial = value;
                }
                this.variables.set_3(owner.gdObject, path, initial);
            }
        }
        

        function fieldPath_1(key) {
            return this.propertyPath_2(::String.valueOf_1(this.arguments.get_1("Behavior")), key);
        }
        

        function hasBehaviorField_1(key) {
            return ((this.arguments.containsKey_1("Behavior") && ::jinstanceof(this.arguments.get_1("Object"), "GDGameLayer")) && this.variables.has_2(this.target_1("Object").gdObject, this.fieldPath_1(key)));
        }
        

        function behaviorField_1(key) {
            return this.variables.get_2(this.target_1("Object").gdObject, this.fieldPath_1(key));
        }
        

        function text_1(value) {
            local expression = ::jcall(value, "trim_0");
            if ((!this.arguments.containsKey_1(expression) && this.hasBehaviorField_1(expression))) {
                local field = this.behaviorField_1(expression);
                if (::jinstanceof(field, "String")) {
                    return field;
                }
            }
            local dot = ::jcall(expression, "indexOf_1", '.');
            local separator = ::jcall(expression, "indexOf_1", "::");
            if ((((((((dot > 0) && (separator > dot)) && ::jcall(expression, "endsWith_1", "()")) && (::jcall(expression, "indexOf_1", '(') == ::jint(::jcall(expression, "length_0") - 2))) && ::jinstanceof(this.arguments.get_1(::jcall(expression, "substring_2", 0, dot)), "GDGameLayer")) && (::jcall(expression, "indexOf_1", ' ') < 0)) && (::jcall(expression, "indexOf_1", '+') < 0))) {
                return ::String.valueOf_1(this.property_1(::jcall(expression, "replace_2", "::this.gdUtil.", "::")));
            }
            return ::GDInstructionOperands.text_1.call(this, value);
        }
        

        function property_1(expression) {
            local dot = ::jcall(expression, "indexOf_1", '.');
            local marker = ::jcall(expression, "indexOf_1", "::");
            local name = ::jcall(expression, "substring_2", ::jint(dot + 1), marker);
            local behavior = ::String.valueOf_1(this.arguments.getOrDefault_2(name, name));
            local owner = this.target_1(::jcall(expression, "substring_2", 0, dot));
            local member = ::jcall(expression, "substring_2", ::jint(marker + 2), ::jint(::jcall(expression, "length_0") - 2));
            if ((::jcall("PlayingCard", "equals_1", behavior) || ((::jcall("Behavior", "equals_1", name) && ::jcall("PlayingCard", "equals_1", this.behaviorType))))) {
                if (((::jcall("Value", "equals_1", member) || ::jcall("SuiteId", "equals_1", member)) || ::jcall("Id", "equals_1", member))) {
                    return ::GDInstructionOperands.cardNumber_2(this.cardId_2(owner, behavior), member);
                }
            }
            if (::jcall(member, "equals_1", "MaxSpeed")) {
                return this.state.platforms.maximumSpeed_1(owner);
            }
            if (::jcall(member, "startsWith_1", "Property")) {
                return this.variables.get_2(owner.gdObject, this.propertyPath_2(behavior, ::jcall(member, "substring_1", 8)));
            }
            local type_ = ((::jcall("Behavior", "equals_1", name) && !::jcall(this.behaviorType, "isEmpty_0")) ? this.behaviorType : behavior);
            local node = this.game.extensionNode_2((((((this.extension + "__") + type_) + "__") + member) + "GDNode"), this.registry);
            node.processExtensionParams_4([this, owner, behavior], ::jnewarray(3, 0), ::jnewarray(3, 0), ::jnewarray(3, 0.0));
            return node.getReturnValue_0();
        }
        

        function number_1(source) {
            local expression = ::jcall(::jcall(::jcall(source, "trim_0"), "replace_2", "::this.gdUtil.", "::"), "replace_2", "this.gdUtil.", "");
            if (::jcall(expression, "startsWith_1", "PlayingCard::")) {
                return ::GDInstructionOperands.number_1.call(this, expression);
            }
            if ((this.hasBehaviorField_1(expression) && ::jinstanceof(this.behaviorField_1(expression), "Number"))) {
                return ::jcall((this.behaviorField_1(expression)), "doubleValue_0");
            }
            if (::jcall(expression, "startsWith_1", "Inventories[")) {
                return ::GDInstructionOperands.number_1.call(this, this.structurePath_1(expression));
            }
            if ((::jcall(expression, "startsWith_1", "round(") && ::jcall(expression, "endsWith_1", ")"))) {
                return ::Math.round_1(this.number_1(::jcall(expression, "substring_2", 6, ::jint(::jcall(expression, "length_0") - 1))));
            }
            if ((::jcall(expression, "startsWith_1", "RandomFloatInRange(") && ::jcall(expression, "endsWith_1", ")"))) {
                local args = ::jcall(expression, "substring_2", 19, ::jint(::jcall(expression, "length_0") - 1));
                local split = ::GDInstructionOperands.operator_2(args, ",");
                return this.util.RandomFloatInRange_2(this.number_1(::jcall(args, "substring_2", 0, split)), this.number_1(::jcall(args, "substring_1", ::jint(split + 1))));
            }
            if ((::jcall(expression, "startsWith_1", "max(") && ::jcall(expression, "endsWith_1", ")"))) {
                local args = ::jcall(expression, "substring_2", 4, ::jint(::jcall(expression, "length_0") - 1));
                local split = ::GDInstructionOperands.operator_2(args, ",");
                return ::Math.max_2(this.number_1(::jcall(args, "substring_2", 0, split)), this.number_1(::jcall(args, "substring_1", ::jint(split + 1))));
            }
            local dot = ::jcall(expression, "indexOf_1", '.');
            if ((((((((((dot > 0) && (::jcall(expression, "indexOf_1", "::") > dot)) && ::jinstanceof(this.arguments.get_1(::jcall(expression, "substring_2", 0, dot)), "GDGameLayer")) && ::jcall(expression, "endsWith_1", "()")) && (::jcall(expression, "indexOf_1", '(') == ::jint(::jcall(expression, "length_0") - 2))) && (::jcall(expression, "indexOf_1", '*') < 0)) && (::jcall(expression, "indexOf_1", '/') < 0)) && (::jcall(expression, "indexOf_1", '+') < 0)) && (::jcall(expression, "indexOf_1", '-') < 0))) {
                return ::jcall((this.property_1(expression)), "doubleValue_0");
            }
            return ::GDInstructionOperands.number_1.call(this, expression);
        }
        

        function paintColor_3(drawing, color, alpha) {
            local first = ::jcall(color, "indexOf_1", ';');
            local last = ::jcall(color, "lastIndexOf_1", ';');
            local rgb = ::jint(::jint(::jint(::Integer.parseInt_1(::jcall(color, "substring_2", 0, first)) * 65536) + ::jint(::Integer.parseInt_1(::jcall(color, "substring_2", ::jint(first + 1), last)) * 256)) + ::Integer.parseInt_1(::jcall(color, "substring_1", ::jint(last + 1))));
            drawing.addFillColor_1(::BasicColorFactory.getInstance_0().createInstanceA_2(::jint(alpha << (24 & 31)), rgb));
        }
        

        function draw_2(kind, args) {
            local drawing = this.target_1(args[0]).primitiveDrawing;
            switch (kind) {
            case "FillOpacity":
                    this.opacity = ::jd2i(this.number_1(args[2]));
                    return;
            case "OutlineOpacity":
                    this.outlineOpacity = ::jd2i(this.number_1(args[2]));
                    return;
            case "OutlineSize":
                    this.outlineWidth = ::jd2i(this.number_1(args[2]));
                    return;
            case "FillColor":
                    this.fillColor = this.color_1(args[1]);
                    return;
            case "OutlineColor":
                    this.outlineColor = this.color_1(args[1]);
                    return;
            case "Rectangle":
                    local x = ::jd2i(this.number_1(args[1]));
                    local y = ::jd2i(this.number_1(args[2]));
                    local right = ::jd2i(this.number_1(args[3]));
                    local bottom = ::jd2i(this.number_1(args[4]));
                    local border = this.outlineWidth;
                    if ((border > 0)) {
                        this.paintColor_3(drawing, this.outlineColor, this.outlineOpacity);
                        drawing.addFillRectangle_4(x, y, right, bottom);
                    }
                    this.paintColor_3(drawing, this.fillColor, this.opacity);
                    drawing.addFillRectangle_4(::jint(x + border), ::jint(y + border), ::jint(right - border), ::jint(bottom - border));
                    return;
            case "Circle":
                    local cx = ::jd2i(this.number_1(args[1]));
                    local cy = ::jd2i(this.number_1(args[2]));
                    local radius = ::jd2i(this.number_1(args[3]));
                    this.paintColor_3(drawing, this.fillColor, this.opacity);
                    for (local row = ::jint(-radius); (row <= radius); row += (row != 2147483647 ? 1 : -4294967295)) {
                        local chord = ::jd2i(::Math.sqrt_1((((radius).tofloat() * (radius).tofloat()) - ((row).tofloat() * (row).tofloat()))));
                        drawing.addFillRectangle_4(::jint(cx - chord), ::jint(cy + row), ::jint(::jint(cx + chord) + 1), ::jint(::jint(cy + row) + 1));
                    }
                    return;
            default:
                    throw ::UnsupportedOperationException().jinit_UnsupportedOperationException_1(("Primitive drawing " + kind));
            }
        }
        

        function color_1(arg) {
            return (::jcall(arg, "contains_1", "::") ? ::String.valueOf_1(this.property_1(::jcall(arg, "replace_2", "::this.gdUtil.", "::"))) : this.text_1(arg));
        }
        

        function action_3(type_, inverted, parameters) {
            if (this.receiverDeleted) {
                return;
            }
            switch (type_) {
            case "PlayingCard::PlayingCard::SetCardId":
                    this.setCardId_3(this.target_1(parameters[0]), ::String.valueOf_1(this.arguments.getOrDefault_2(parameters[1], parameters[1])), this.number_1(parameters[2]));
                    return;
            case "Tween::TweenBehavior::AddObjectWidthTween2":
            case "Tween::TweenBehavior::AddObjectHeightTween2":
                    this.state.tweens.startSize_8(this.target_1(parameters[0]), this.text_1(parameters[2]), ::jcall(type_, "endsWith_1", "WidthTween2"), this.number_1(parameters[3]), this.text_1(parameters[4]), this.state.sceneTime_0(), ::jd2l(((1000.0 * this.number_1(parameters[5])))), this.truth_1(parameters[6]));
                    return;
            case "TextObject::ChangeColor":
                    { let jso1 = this.target_1(parameters[0]).textStyle_0(); jso1.color = ::GDRichText.rgb_1(this.text_1(parameters[1])) };
                    return;
            case "TextObject::ShowShadow":
                    { let jso1 = this.target_1(parameters[0]).textStyle_0(); jso1.shadow = (::jcall("yes", "equals_1", parameters[1]) || ::Boolean.parseBoolean_1(parameters[1])) };
                    return;
            case "TextObject::SetOutline":
                    local outline = this.target_1(parameters[0]).textStyle_0();
                    outline.outline = ::GDRichText.rgb_1(this.text_1(parameters[1]));
                    outline.outlineWidth = ::jd2i(this.number_1(parameters[2]));
                    return;
            case "TextObject::SetShadow":
                    local shadow = this.target_1(parameters[0]).textStyle_0();
                    shadow.shadowColor = ::GDRichText.rgb_1(this.text_1(parameters[1]));
                    shadow.distance = ::jd2i(this.number_1(parameters[3]));
                    shadow.direction = this.number_1(parameters[4]);
                    return;
            case "TextObject::Text::SetFontSize":
                    { let jso1 = this.target_1(parameters[0]).textStyle_0(); jso1.size = ::Math.max_2(1, ::jd2i(this.number_1(parameters[2]))) };
                    return;
            case "TextObject::String":
                    local label = this.target_1(parameters[0]);
                    local content = this.text_1(parameters[2]);
                    label.setText_1((::jcall("+", "equals_1", parameters[1]) ? (label.Text_0() + content) : content));
                    return;
            case "TiledSpriteObject::Opacity":
            case "SetX":
            case "SetY":
                    local eventAction = (::jcall(type_, "equals_1", "SetX") ? "MettreX" : (::jcall(type_, "equals_1", "SetY") ? "MettreY" : (::jcall(type_, "equals_1", "TiledSpriteObject::Opacity") ? "Opacity" : type_)));
                    local actionArgs = ::Arrays.copyOf_2(parameters, parameters.len());
                    if ((::jcall(type_, "equals_1", "SetX") || ::jcall(type_, "equals_1", "SetY"))) {
                        actionArgs[2] = ::Double.toString_1(this.number_1(parameters[2]));
                    }
                    local action = ::GDInstruction().jinit_GDInstruction_6(this.scene, this.game, ::jnewarray(0, null), eventAction, false, actionArgs);
                    action.arguments.putAll_1(this.arguments);
                    action.execute_0();
                    return;
            case "RotateTowardAngle":
                    local turning = this.target_1(parameters[0]);
                    local difference = ::Math.IEEEremainder_2((this.number_1(parameters[1]) - (turning.gdObject.Angle_0()).tofloat()), 360.0);
                    local speedLimit = ::Math.abs_1(this.number_1(parameters[2]));
                    local maxTurn = ((speedLimit == 0.0) ? 180 : (speedLimit * this.util.TimeDelta_0()));
                    this.state.eventForces.rotate_2(turning, ::Math.max_2(-maxTurn, ::Math.min_2(maxTurn, difference)));
                    return;
            case "SetAngle":
                    local rotated = this.target_1(parameters[0]);
                    rotated.gdObject.setAngle_2(::jshort(::Math.round_1(this.number_1(parameters[2]))), rotated);
                    return;
            case "AddForceTowardPosition":
            case "RotateTowardPosition":
                    local aimed = this.target_1(parameters[0]);
                    local dx = (this.number_1(parameters[1]) - (aimed.gdObject.CenterX_0()).tofloat());
                    local dy = (this.number_1(parameters[2]) - (aimed.gdObject.CenterY_0()).tofloat());
                    if (((dx == 0.0) && (dy == 0.0))) {
                        return;
                    }
                    local direction = ::Math.toDegrees_1(::Math.atan2_2(dy, dx));
                    if (::jcall("AddForceTowardPosition", "equals_1", type_)) {
                        this.state.eventForces.add_3(aimed, direction, this.number_1(parameters[3]));
                    } else {
                        local current = (aimed.gdObject.Angle_0()).tofloat();
                        local speed = ::Math.abs_1(this.number_1(parameters[3]));
                        local limit = ((speed == 0.0) ? 180 : (speed * this.util.TimeDelta_0()));
                        local turn = ::Math.IEEEremainder_2((direction - current), 360);
                        aimed.gdObject.setAngle_2(::jshort(::Math.round_1((current + ::Math.max_2(-limit, ::Math.min_2(limit, turn))))), aimed);
                    }
                    return;
            case "AddForceAL":
                    this.state.eventForces.add_3(this.target_1(parameters[0]), this.number_1(parameters[1]), this.number_1(parameters[2]));
                    return;
            case "ClearForces":
            case "Arreter":
                    this.state.eventForces.stop_1(this.target_1(parameters[0]));
                    return;
            case "SetNumberVariable":
                    if (this.hasBehaviorField_1(parameters[0])) {
                        this.assign_4(this.target_1("Object").gdObject, this.fieldPath_1(parameters[0]), parameters[1], parameters[2]);
                        return;
                    }
                    this.assign_3(parameters[0], parameters[1], parameters[2]);
                    return;
            case "SetBooleanVariable":
                    if (this.hasBehaviorField_1(parameters[0])) {
                        this.variables.set_3(this.target_1("Object").gdObject, this.fieldPath_1(parameters[0]), this.truth_1(parameters[1]));
                        return;
                    }
                    break;
            case "SetStringVariable":
                    if ((!this.hasBehaviorField_1(parameters[0]) && ::jcall("=", "equals_1", parameters[1]))) {
                        this.variables.set_3(this.scene, this.indexedPath_1(parameters[0]), this.text_1(parameters[2]));
                        return;
                    }
                    if (this.hasBehaviorField_1(parameters[0])) {
                        local prefix = (::jcall("+", "equals_1", parameters[1]) ? ::String.valueOf_1(this.behaviorField_1(parameters[0])) : "");
                        this.variables.set_3(this.target_1("Object").gdObject, this.fieldPath_1(parameters[0]), (prefix + ::jstr(this.text_1(parameters[2]))));
                        return;
                    }
                    break;
            case "PlaySound":
                    this.game.playExtensionSound_1(parameters[1]);
                    return;
            case "SceneVariablePushNumber":
            case "SceneVariableRemoveAt":
            case "GlobalVariableRemoveAt":
            case "GlobalVariablePushString":
            case "PushStringToObjectVariable":
            case "CopyVariableToArgument":
            case "CopyVariableToArgument2":
            case "CopyArgumentToVariable":
            case "CopyArgumentToVariable2":
            case "SetZOrder":
            case "VariableRemoveChild":
                    local operation = (::jcall("CopyArgumentToVariable", "equals_1", type_) ? "CopyArgumentToVariable2" : type_);
                    local copyOut = (::jcall(type_, "equals_1", "CopyVariableToArgument") || ::jcall(type_, "equals_1", "CopyVariableToArgument2"));
                    local operands = (copyOut ? [parameters[0], this.indexedPath_1(parameters[1])] : parameters);
                    local instruction = ::GDInstruction().jinit_GDInstruction_6(this.scene, this.game, ::jnewarray(0, null), operation, false, operands);
                    instruction.arguments.putAll_1(this.arguments);
                    instruction.execute_0();
                    return;
            case "ResetTimer":
                    this.state.resetTimer_1(this.text_1(parameters[1]));
                    return;
            case "RemoveTimer":
                    this.state.removeTimer_1(this.text_1(parameters[1]));
                    return;
            case "ModVarGlobal":
                    this.assign_4(this.game, this.indexedPath_1(parameters[0]), parameters[1], parameters[2]);
                    return;
            case "ModVarGlobalTxt":
                    {
                        local path = this.indexedPath_1(parameters[0]);
                        local before = ((::jcall("+", "equals_1", parameters[1]) && this.variables.has_2(this.game, path)) ? ::jcall(this.variables.get_2(this.game, path), "toString_0") : "");
                        this.variables.set_3(this.game, path, (before + ::jstr(this.text_1(parameters[2]))));
                        return;
                    }
            case "SetGlobalVariableAsBoolean":
                    this.variables.set_3(this.game, this.indexedPath_1(parameters[0]), this.truth_1(parameters[1]));
                    return;
            case "ResetObjectTimer":
                    this.state.resetObjectTimer_2(this.target_1(parameters[0]), this.text_1(parameters[1]));
                    return;
            case "RemoveObjectTimer":
                    this.state.removeObjectTimer_2(this.target_1(parameters[0]), this.text_1(parameters[1]));
                    return;
            case "SetReturnBoolean":
                    this.returned = this.truth_1(parameters[0]);
                    this.hasReturn = true;
                    return;
            case "SetReturnString":
                    this.returned = this.text_1(parameters[0]);
                    this.hasReturn = true;
                    return;
            case "EnableEffect":
            case "SetEffectStringParameter":
                    local effect = ::GDInstruction().jinit_GDInstruction_6(this.scene, this.game, ::jnewarray(0, null), type_, false, parameters);
                    effect.arguments.putAll_1(this.arguments);
                    effect.execute_0();
                    return;
            case "SetSceneVariableAsBoolean":
                    this.variables.set_3(this.scene, this.indexedPath_1(parameters[0]), this.truth_1(parameters[1]));
                    return;
            case "Create":
                    local name = parameters[1];
                    if (!this.factories.containsKey_1(name)) {
                        throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("No creation binding for " + name));
                    }
                    local created = this.factories.get_1(name).create_4(this.state, ::jd2i(this.number_1(parameters[2])), ::jd2i(this.number_1(parameters[3])), this.text_1(parameters[4]));
                    this.layers_1(name).add_1(created);
                    this.select_2(name, created);
                    return;
            case "ChangeWidth":
            case "ChangeHeight":
                    local target = this.target_1(parameters[0]);
                    local size = ::jd2i(this.number_1(parameters[2]));
                    if (!::jcall("=", "equals_1", parameters[1])) {
                        throw ::UnsupportedOperationException().jinit_UnsupportedOperationException_1(((type_ + " ") + parameters[1]));
                    }
                    target.gdObject.updateSize_2((::jcall(type_, "equals_1", "ChangeWidth") ? size : target.gdObject.width), (::jcall(type_, "equals_1", "ChangeHeight") ? size : target.gdObject.height));
                    target.updateSize_0();
                    return;
            case "Delete":
                    foreach (anyType in ::jforeach(this.layers_1(parameters[0]))) {
                        if (!anyType.isDestroyed_0()) {
                            anyType.setDestroyed_1(true);
                        }
                    }
                    this.layers_1(parameters[0]).clear_0();
                    if ((::jcall("Object", "equals_1", parameters[0]) && this.arguments.containsKey_1("Behavior"))) {
                        this.receiverDeleted = true;
                    }
                    this.arguments.remove_1(parameters[0]);
                    return;
            case "TopDownMovementBehavior::SimulateLeftKey":
            case "TopDownMovementBehavior::SimulateRightKey":
            case "TopDownMovementBehavior::SimulateUpKey":
            case "TopDownMovementBehavior::SimulateDownKey":
                    this.state.topDown.control_2(this.target_1(parameters[0]), ::jcall(type_, "substring_2", ::jint(::jcall(type_, "indexOf_1", "::Simulate") + 10), ::jint(::jcall(type_, "length_0") - 3)));
                    return;
            case "PlatformBehavior::SimulateRightKey":
            case "PlatformBehavior::SimulateLeftKey":
                    this.state.platforms.control_2(this.target_1(parameters[0]), (::jcall(type_, "endsWith_1", "RightKey") ? "Right" : "Left"));
                    return;
            case "PlatformBehavior::MaxSpeed":
                    this.state.platforms.setMaximumSpeed_2(this.target_1(parameters[0]), this.number_1(parameters[3]));
                    return;
            case "PlatformBehavior::IgnoreDefaultControls":
                    this.state.platforms.ignoreControls_2(this.target_1(parameters[0]), this.truth_1(parameters[2]));
                    return;
            case "PlatformBehavior::ChangePlatformType":
                    this.state.platforms.jumpThrough_2(this.target_1(parameters[0]), ::jcall("Jumpthru", "equals_1", this.text_1(parameters[2])));
                    return;
            case "SetBooleanObjectVariable":
            case "SetObjectVariableAsBoolean":
                    this.variables.set_3(this.target_1(parameters[0]).gdObject, parameters[1], this.truth_1(parameters[2]));
                    return;
            case "SeparateFromObjects":
                    foreach (other in ::jforeach(this.layers_1(parameters[1]))) {
                        this.separate_2(this.target_1(parameters[0]), other);
                    }
                    return;
            case "SetStringObjectVariable":
                    local ownerLayer = this.target_1(parameters[0]);
                    local fieldName = this.indexedPath_1(parameters[1]);
                    local prefix = ((::jcall("+", "equals_1", parameters[2]) && this.variables.has_2(ownerLayer.gdObject, fieldName)) ? ::String.valueOf_1(this.variables.get_2(ownerLayer.gdObject, fieldName)) : "");
                    this.variables.set_3(ownerLayer.gdObject, fieldName, (prefix + ::jstr(this.text_1(parameters[3]))));
                    return;
            case "SetNumberObjectVariable":
            case "ModVarObjet":
                    this.assign_4(this.target_1(parameters[0]).gdObject, parameters[1], parameters[2], parameters[3]);
                    return;
            default:
                    break;
            }
            if (::jcall(type_, "startsWith_1", "PrimitiveDrawing::")) {
                this.draw_2(::jcall(type_, "substring_1", ::jcall("PrimitiveDrawing::", "length_0")), parameters);
                return;
            }
            if ((((::jcall(type_, "equals_1", "Montre") || ::jcall(type_, "equals_1", "Cache")) || ::jcall(type_, "equals_1", "Show")) || ::jcall(type_, "equals_1", "Hide"))) {
                this.target_1(parameters[0]).setVisible_1((::jcall(type_, "equals_1", "Montre") || ::jcall(type_, "equals_1", "Show")));
                return;
            }
            local separator = ::jcall(type_, "lastIndexOf_1", "::");
            if ((separator > 0)) {
                local member = ::jcall(type_, "substring_1", ::jint(separator + 2));
                if ((::jcall(member, "startsWith_1", "SetProperty") && (parameters.len() == 3))) {
                    local behavior = ::String.valueOf_1(this.arguments.getOrDefault_2(parameters[1], parameters[1]));
                    local path = this.propertyPath_2(behavior, ::jcall(member, "substring_1", ::jcall("SetProperty", "length_0")));
                    this.variables.set_3(this.target_1(parameters[0]).gdObject, path, this.truth_1(parameters[2]));
                    return;
                }
                if ((::jcall(member, "startsWith_1", "SetProperty") && (parameters.len() == 4))) {
                    local behavior = ::String.valueOf_1(this.arguments.getOrDefault_2(parameters[1], parameters[1]));
                    local path = this.propertyPath_2(behavior, ::jcall(member, "substring_1", ::jcall("SetProperty", "length_0")));
                    local owner = this.target_1(parameters[0]).gdObject;
                    if (::jinstanceof(this.variables.get_2(owner, path), "String")) {
                        this.variables.set_3(owner, path, this.text_1(parameters[3]));
                    } else {
                        this.assign_4(owner, path, parameters[2], parameters[3]);
                    }
                    return;
                }
                if (((parameters.len() >= 4) && ::jcall(parameters[2], "equals_1", "="))) {
                    local node = this.game.extensionNode_2((::jcall(type_, "replace_2", "::", "__") + "GDNode"), this.registry);
                    local objects = [this, this.target_1(parameters[0]), parameters[1], ::Double.valueOf_1(this.number_1(parameters[3]))];
                    node.processExtensionParams_4(objects, ::jnewarray(4, 0), ::jnewarray(4, 0), ::jnewarray(4, 0.0));
                    return;
                }
            }
            if (::jcall(type_, "startsWith_1", (this.extension + "::"))) {
                this.dispatch_2(type_, parameters);
                return;
            }
            throw ::UnsupportedOperationException().jinit_UnsupportedOperationException_1(("Extension action " + type_));
        }
        

        function setResult_1(expression) {
            this.result = this.number_1(expression);
        }
}


