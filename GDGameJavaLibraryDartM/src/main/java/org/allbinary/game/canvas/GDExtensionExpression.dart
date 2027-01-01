// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/lang/reflect/Array.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/Arrays.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/java/util/Map.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRichText.dart';
import 'package:allbinary/org/allbinary/game/layer/GDPrimitiveDrawing.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNode.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGlobals.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSceneGlobals.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstruction.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDExtensionObjectList.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionVariables.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionOperands.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDShadowClones.dart';

// Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
class GDExtensionExpression extends GDNode {
    late GDGlobals game;
    late Object registry;
    late List<String?> names;
    dynamic result;

    // Java field initializers run after the base constructor
    void initFieldsGDExtensionExpression() {
    
    
    
    this.result = 0;
    }
    

    GDExtensionExpression(int id, GDGlobals game, dynamic registry, List<String?> names) : super(id) {
        this.initFieldsGDExtensionExpression();
        
        this.game = game;
        this.names = names;
        this.registry = registry;
    }
    

    @override
    bool processExtensionParams(dynamic objects, dynamic ints, covariant List<int> longs, covariant List<double> floats) {
        final Frame frame = Frame(GDSceneGlobals.current(), this.game, this.registry);
        if (objects != null && objects.length > 0 && ((objects[0] as dynamic) is HashMap)) {
            for (Entry entry in jiterate<Entry>((((objects[0] as dynamic) as HashMap)).entrySet())) {
                if ((entry.getValue() is GDGameLayer)) {
                    frame.bind(jstr(entry.getKey()), entry.getValue());
                }
            }
        }
        for (int i = 1; i < this.names.length; i++) {
            if (objects != null && i < objects.length && objects[i] != null) {
                frame.bind((this.names[i] as dynamic), (objects[i] as dynamic));
            } else if (ints != null && i < ints.length) {
                frame.bind((this.names[i] as dynamic), ints[i]);
            }
        }
        try {
            if (objects != null && objects.length > 0 && ((objects[0] as dynamic) is List<List<String?>?>)) {
                for (List<String?> entry in jiterate<List<String?>>(((objects[0] as dynamic) as List<List<String?>?>))) {
                    frame.defaultValue((entry[0] as dynamic), (entry[1] as dynamic), (entry[2] as dynamic));
                }
            }
            this.evaluate(frame);
            this.result = (frame.hasReturn ? frame.returned : frame.result);
            return true;
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic problem = jcaught;
            throw JException('IllegalStateException', problem);
            }
        }
    }
    

    void applyTo(GDInstruction caller, dynamic layer, List<List<String?>?> defaults) {
        final List<Object?> args = List<Object?>.filled(this.names.length, null);
        args[0] = defaults;
        args[1] = layer;
        args[2] = caller.p(1);
        for (int i = 3; i < args.length; i++) {
            final String argument = caller.p(i - 1);
            if (this.numericParameter(i)) {
                args[i] = caller.n(i - 1);
            } else {
                args[i] = argument;
            }
        }
        this.processExtensionParams(args, jTagJavaArray('INT', List<int>.filled(args.length, 0)), jTagJavaArray('LONG', List<int>.filled(args.length, 0)), jTagJavaArray('FLOAT', List<double>.filled(args.length, 0.0)));
    }
    

    bool processBehavior(GDSceneGlobals scene, List<String?> params, List<String?> types, int index, List<GDGameLayer?> picks, List<GDExtensionObjectList> factories) {
        final Frame frame = Frame(scene, this.game, this.registry);
        final ArrayList layers = ArrayList();
        frame.context = picks;
        frame.collect((params[0] as dynamic), layers);
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = layers.get(i);
            if (index >= 0 && i != index) {
                continue;
            }
            if (picks.length > 0 && !GDExtensionExpression.contains(picks, layer) && GDExtensionExpression.hasSelection(picks, layers)) {
                continue;
            }
            final List<Object?> args = List<Object?>.filled(this.names.length, null);
            args[1] = layer;
            for (int p = 1; p < types.length && p < params.length; p = jint(p + 1)) {
                if ((("objectListOrEmptyIfJustDeclared" == (types[p] as dynamic)) || ("objectList" == (types[p] as dynamic))) && factories.length > 0) {
                    args[p + 1] = factories[0];
                } else if (("expression" == (types[p] as dynamic))) {
                    args[p + 1] = frame.number((params[p] as dynamic));
                } else {
                    args[p + 1] = frame.text((params[p] as dynamic));
                }
            }
            if (args.length == jint(types.length + 2) && ("Value" == (this.names[this.names.length - 1] as dynamic)) && params.length > types.length) {
                final int valueIndex = (("=" == (params[types.length - 1] as dynamic)) ? types.length : jint(types.length + 1));
                if (valueIndex < params.length) {
                    args[args.length - 1] = frame.number((params[valueIndex] as dynamic));
                }
            }
            this.processExtensionParams(args, jTagJavaArray('INT', List<int>.filled(args.length, 0)), jTagJavaArray('LONG', List<int>.filled(args.length, 0)), jTagJavaArray('FLOAT', List<double>.filled(args.length, 0.0)));
        }
        return true;
    }
    

    static bool contains(dynamic picks, dynamic layer) {
        for (GDGameLayer picked in jiterate<GDGameLayer>(picks)) {
            if (identical(picked, layer)) {
                return true;
            }
        }
        return false;
    }
    

    static bool hasSelection(List<GDGameLayer?> picks, ArrayList layers) {
        for (GDGameLayer picked in jiterate<GDGameLayer>(picks)) {
            if (layers.contains(picked)) {
                return true;
            }
        }
        return false;
    }
    

    void initializeBehavior(BasicArrayList layers, String behavior, List<List<String?>?> defaults) {
        final GDInstructionVariables variables = GDSceneGlobals.current().instructions.variables;
        final String initialized = "__behavior." + jstr(behavior) + ".__initialized";
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = jJavaCast<GDGameLayer>(layers.get(i));
            if (variables.has(layer.gdObject, initialized)) {
                continue;
            }
            final List<Object?> parameters = <Object?>[defaults, layer, behavior];
            this.processExtensionParams(parameters, jTagJavaArray('INT', List<int>.filled(3, 0)), jTagJavaArray('LONG', List<int>.filled(3, 0)), jTagJavaArray('FLOAT', List<double>.filled(3, 0.0)));
            variables.set(layer.gdObject, initialized, true);
        }
    }
    

    void stepBehavior(BasicArrayList layers, String behavior, List<List<String?>?> defaults) {
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = jJavaCast<GDGameLayer>(layers.get(i));
            if (!GDSceneGlobals.current().instructions.enabled(layer, behavior)) {
                continue;
            }
            final List<Object?> parameters = <Object?>[defaults, layer, behavior];
            this.processExtensionParams(parameters, jTagJavaArray('INT', List<int>.filled(3, 0)), jTagJavaArray('LONG', List<int>.filled(3, 0)), jTagJavaArray('FLOAT', List<double>.filled(3, 0.0)));
        }
    }
    

    String operatorGetter() {
        return "";
    }
    

    bool numericParameter(int position) {
        return false;
    }
    

    void evaluate(Frame frame) {
        throw JException('UnsupportedOperationException', "Missing expression body");
    }
    

    @override
    Object getReturnValue() {
        return this.result;
    }
}

class Frame extends GDInstructionOperands {
    late HashMap groups;
    late HashMap factories;
    int iterationCount = 0;
    double result = 0.0;
    late Object returned;
    bool hasReturn = false;
    bool receiverDeleted = false;
    late Object registry;
    dynamic extension;
    late String behaviorType;
    int opacity = 0;
    int outlineOpacity = 0;
    int outlineWidth = 0;
    dynamic fillColor;
    late String outlineColor;

    // Java field initializers run after the base constructor
    void initFieldsFrame() {
        this.groups = HashMap();
        this.factories = HashMap();
        this.iterationCount = 0;
        this.result = 0.0;
        this.returned = 0;
        this.hasReturn = false;
        this.receiverDeleted = false;
        
        this.extension = "";
        this.behaviorType = "";
        this.opacity = 255;
        this.outlineOpacity = 255;
        this.outlineWidth = 0;
        this.fillColor = "255;255;255";
        this.outlineColor = "0;0;0";
    }
        

        bool canContinue() {
            if ((this.iterationCount = jint(this.iterationCount + 1)) > 1000000) {
                throw JException('IllegalStateException', "Extension loop did not finish");
            }
            return true;
        }
        

        int repetitions(String expression) {
            return JMath.maxInt(0, JMath.toInt32(this.number(expression)));
        }
        

        dynamic indexedPath(dynamic path) {
            int start = JString.indexOf(path, 91);
            if (start < 0) {
                return path;
            }
            final StringBuilder result = StringBuilder(path.substring(0, start));
            while (start >= 0) {
                final int end = JString.indexOf(path, 93, jint(start + 1));
                if (end < 0) {
                    throw JException('IllegalArgumentException', path);
                }
                final String key = path.substring(jint(start + 1), end);
                if (key.contains("GetArgumentAsString(")) {
                    result.appendChar(46).append(this.text(key));
                } else if ((this.arguments.get(key) is String)) {
                    result.appendChar(46).append(this.arguments.get(key));
                } else {
                    result.appendChar(46).append(JMath.toInt32(this.number(key)));
                }
                start = JString.indexOf(path, 91, jint(end + 1));
                result.append(path, jint(end + 1), (start < 0 ? path.length : start));
            }
            return result.toString();
        }
        

        Frame(dynamic scene, GDGlobals game, dynamic registry) : super(scene, game) {
            this.initFieldsFrame();
            
            this.registry = registry;
        }
        

        void bind(String name, dynamic value) {
            final ArrayList layers = ArrayList();
            if ((value is GDExtensionObjectList)) {
                final GDExtensionObjectList factory = value;
                this.factories.put(name, factory);
                this.bind(name, factory.instances);
                return;
            }
            if ((value is BasicArrayList)) {
                final BasicArrayList group = value;
                for (int i = 0; i < group.size(); i++) {
                    layers.add(jJavaCast<GDGameLayer>(group.get(i)));
                }
            } else if ((value is List<GDGameLayer?>)) {
                for (GDGameLayer layer in jiterate<GDGameLayer>(((value as dynamic) as List<GDGameLayer?>))) {
                    if (layer != null) {
                        layers.add(layer);
                    }
                }
            } else if ((value is GDGameLayer)) {
                layers.add(value);
            } else {
                this.arguments.put(name, value);
                return;
            }
            this.groups.put(name, layers);
            if (!layers.isEmpty()) {
                this.select(name, layers.get(0));
            }
        }
        

        ArrayList layers(String name) {
            if (!this.groups.containsKey(name)) {
                throw JException('IllegalArgumentException', "No object argument " + jstr(name));
            }
            return this.groups.get(name);
        }
        

        ArrayList snapshot(String name) {
            return ArrayList(this.layers(name));
        }
        

        void select(dynamic name, dynamic layer) {
            this.arguments.put(name, layer);
        }
        

        @override
        void collect(covariant String name, covariant ArrayList list) {
            if (this.groups.containsKey(name)) {
                list.clear();
                if ((this.arguments.get(name) is GDGameLayer)) {
                    list.add(jJavaCast<GDGameLayer>(this.arguments.get(name)));
                }
            } else {
                super.collect(name, list);
            }
        }
        

        @override
        int countInstances(covariant String name, bool picked) {
            if (this.groups.containsKey(name)) {
                return this.groups.get(name).size();
            }
            return super.countInstances(name, picked);
        }
        

        ArrayList childKeys(String source) {
            final ArrayList keys = ArrayList();
            final dynamic container = this.variables.get(this.scene, source);
            if ((container is Map)) {
                for (Object key in jiterate<Object>((container).keySet())) {
                    keys.add(jstr(key));
                }
            } else if (jClassName(container).isArray()) {
                for (int i = 0; i < Array.getLength(container); i++) {
                    keys.add(jstr(i));
                }
            }
            return keys;
        }
        

        void bindChild(String source, String key, String keyName, String valueName) {
            final dynamic container = this.variables.get(this.scene, source);
            final dynamic child = ((container is Map) ? ((container as Map)).get(key) : Array.get(container, Integer.parseInt(key)));
            if (!keyName.isEmpty) {
                this.arguments.put(keyName, key);
            }
            if (!valueName.isEmpty) {
                this.arguments.put(valueName, child);
            }
        }
        

        void animateClones() {
            final GDGameLayer source = this.target("Object");
            if (source.isDestroyed()) {
                return;
            }
            dynamic shadows = this.state.shadows.get(source);
            if (shadows == null) {
                shadows = GDShadowClones(source);
                this.state.shadows.put(source, shadows);
            }
            shadows.animate(this.state, this.factories.get("Clone"), JMath.toInt32(this.number("ClonesCount")), JMath.toInt32(this.number("FramesGap")), this.number("OpacityStart"), this.number("OpacityEnd"), this.number("ScaleEnd"), JBox.equals(true, this.behaviorField("MatchScaleX")), JBox.equals(true, this.behaviorField("MatchScaleY")), JBox.equals(true, this.behaviorField("MatchAngle")), JBox.equals(true, this.behaviorField("MatchAnimation")), JBox.equals(true, this.behaviorField("MatchAnimationFrame")), JBox.equals(true, this.behaviorField("MatchHorizontalFlip")), JBox.equals(true, this.behaviorField("MatchVerticalFlip")));
        }
        

        void snapPointyGrid() {
            final double width = this.number("CellWidth");
            final double height = this.number("CellHeight");
            if (width <= 0.0 || height <= 0.0) {
                return;
            }
            final double offsetX = this.number("OffsetX");
            final double offsetY = this.number("OffsetY");
            for (GDGameLayer layer in jiterate<GDGameLayer>(this.layers("Object"))) {
                final double z = ((layer.gdObject.Y()).toDouble() - offsetY) * 4.0 / (3.0 * height);
                final double x = ((layer.gdObject.X()).toDouble() - offsetX) / width - 0.5 * z;
                final double y = -x - z;
                double column = JMath.floor(x + 0.5);
                double row = JMath.floor(z + 0.5);
                final double diagonal = JMath.floor(y + 0.5);
                final double dx = (column - x).abs();
                final double dy = (diagonal - y).abs();
                final double dz = (row - z).abs();
                if (dx > dy && dx > dz) {
                    column = -diagonal - row;
                } else if (dy <= dz) {
                    row = -column - diagonal;
                }
                final int px = jint(JMath.round((column + row * 0.5) * width + offsetX));
                final int py = jint(JMath.round(row * 0.75 * height + offsetY));
                layer.setPosition(px, py, layer.getZP());
                layer.updateGDObject(0);
            }
        }
        

        void setNoiseFrequency() {
            final String name = jstr(this.extension) + "/" + jstr(this.arguments.get("Name"));
            this.state.noiseFrequencies.put(name, Double.parseDouble(jstr(this.arguments.get("Frequency"))));
        }
        

        void readNoiseFrequency() {
            final String name = jstr(this.extension) + "/" + jstr(this.arguments.get("Name"));
            this.result = this.state.noiseFrequencies.getOrDefault(name, 0.0);
        }
        

        void assign([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone]) {
            if (!identical(p2, jnone) && identical(p3, jnone) && jMatchesJavaReference<String>(p0) && jMatchesJavaReference<String>(p1) && jMatchesJavaReference<String>(p2)) {
                this.assign$3(p0, p1, p2);
                return;
            }
            if (!identical(p3, jnone) && jMatchesJavaReference<String>(p1) && jMatchesJavaReference<String>(p2) && jMatchesJavaReference<String>(p3)) {
                this.assign$4(p0, p1, p2, p3);
                return;
            }
            throw JException('NoSuchMethodError', 'assign');
        }

        void assign$3(dynamic path, dynamic op, String source) {
            this.assign(this.scene, this.indexedPath(path), op, source);
        }
        

        void assign$4(dynamic owner, dynamic path, dynamic op, String source) {
            final double right = this.number(source);
            if (("=" == op)) {
                this.variables.set(owner, path, right);
                return;
            }
            final double left = (this.variables.has(owner, path) ? JBox.doubleValue((jJavaCast<num>(this.variables.get(owner, path)))) : 0.0);
            switch (op) {
                case "+":
                    this.variables.set(owner, path, left + right);
                    break;
                case "-":
                    this.variables.set(owner, path, left - right);
                    break;
                case "*":
                    this.variables.set(owner, path, left * right);
                    break;
                case "/":
                    this.variables.set(owner, path, left / right);
                    break;
                default:
                    throw JException('IllegalArgumentException', "Assignment " + jstr(op));
            }
        }
        

        bool firstStep(String event) {
            final GDGameLayer layer = this.target("Object");
            final String key = this.propertyPath(jstr(this.arguments.get("Behavior")), "firstStep" + jstr(event));
            if (this.variables.has(layer.gdObject, key)) {
                return false;
            }
            this.variables.set(layer.gdObject, key, true);
            return true;
        }
        

        double timerSeconds(dynamic params) {
            return this.state.objectSeconds(this.target((params[0] as dynamic)), this.text((params[1] as dynamic)));
        }
        

        Object dispatch(String type, List<String?> parameters) {
            final GDNode function = this.game.extensionNode(JString.replace(type, "::", "__") + "GDNode", this.registry);
            final bool callerSlot = (function is GDExtensionExpression) && JString.indexOf(type, "::") == JString.lastIndexOf(type, "::") && parameters.length > ((function as GDExtensionExpression)).names.length && (this.arguments.get((parameters[0] as dynamic)) is GDGameLayer);
            final int start = (parameters.length > 0 && (parameters[0]!.isEmpty || callerSlot) ? 1 : 0);
            final List<Object?> args = List<Object?>.filled(jint(parameters.length + 1), null);
            for (int i = start; i < parameters.length; i++) {
                final String token = parameters[i]!;
                final int dot = JString.indexOf(token, 46);
                if (this.factories.containsKey(token)) {
                    args[i - start + 1] = this.factories.get(token);
                } else if (dot > 0 && (this.arguments.get(token.substring(0, dot)) is Map)) {
                    args[i - start + 1] = this.variables.get(this.arguments.get(token.substring(0, dot)), token.substring(jint(dot + 1)));
                } else if (this.arguments.containsKey(token)) {
                    args[i - start + 1] = this.arguments.get(token);
                } else if ((function is GDExtensionExpression) && ((function as GDExtensionExpression)).numericParameter(i - start + 1) && !token.isEmpty) {
                    args[i - start + 1] = this.number(token);
                } else if (token.contains("::")) {
                    args[i - start + 1] = this.property(JString.replace(token, "::this.gdUtil.", "::"));
                } else {
                    args[i - start + 1] = this.text(token);
                }
            }
            if ((function is GDExtensionExpression)) {
                final GDExtensionExpression action = function;
                final String getterName = action.operatorGetter();
                if (!getterName.isEmpty && args.length > 2 && parameters.length >= start + 2) {
                    final String operator = parameters[start]!;
                    final double operand = this.number((parameters[start + 1] as dynamic));
                    final int target = action.names.length - 1;
                    JSystem.arraycopy(args, 3, args, 1, target - 1);
                    double value = operand;
                    if (!("=" == operator)) {
                        final GDNode getter = this.game.extensionNode(getterName, this.registry);
                        getter.processExtensionParams(args, jTagJavaArray('INT', List<int>.filled(args.length, 0)), jTagJavaArray('LONG', List<int>.filled(args.length, 0)), jTagJavaArray('FLOAT', List<double>.filled(args.length, 0.0)));
                        final double previous = JBox.doubleValue((jJavaCast<num>(getter.getReturnValue())));
                        switch (operator) {
                            case "+":
                                value = previous + operand;
                                break;
                            case "-":
                                value = previous - operand;
                                break;
                            case "*":
                                value = previous * operand;
                                break;
                            case "/":
                                value = previous / operand;
                                break;
                            default:
                                throw JException('IllegalArgumentException', "Unsupported operator " + jstr(operator));
                        }
                    }
                    args[target] = value;
                }
            }
            function.processExtensionParams(args, jTagJavaArray('INT', List<int>.filled(args.length, 0)), jTagJavaArray('LONG', List<int>.filled(args.length, 0)), jTagJavaArray('FLOAT', List<double>.filled(args.length, 0.0)));
            return function.getReturnValue();
        }
        

        bool condition(String type, bool inverted, List<String?> parameters) {
            if (this.receiverDeleted) {
                return false;
            }
            if (type.startsWith("PlayingCard::PlayingCard::Check")) {
                return inverted != this.checkCard(this.target((parameters[0] as dynamic)), type, jstr(this.arguments.getOrDefault((parameters[1] as dynamic), (parameters[1] as dynamic))), (parameters[2] as dynamic));
            }
            if (("GlobalVolume" == type)) {
                return inverted != GDInstructionOperands.compare(this.game.masterVolume(), (parameters[1] as dynamic), this.number((parameters[2] as dynamic)));
            }
            if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" == type) || ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" == type)) {
                return inverted != this.state.justSwitched(this.target((parameters[0] as dynamic)), type.endsWith("BeenChecked"));
            }
            if (("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" == type)) {
                final GDGameLayer button = this.target((parameters[0] as dynamic));
                return inverted != (button.isVisible() && this.state.hovered(button, this.util.MouseX(), this.util.MouseY()));
            }
            if (("ObjectTimer" == type)) {
                return inverted != (this.timerSeconds(parameters) > this.number((parameters[2] as dynamic)));
            }
            if (("CompareObjectTimer" == type)) {
                return inverted != GDInstructionOperands.compare(this.timerSeconds(parameters), (parameters[2] as dynamic), this.number((parameters[3] as dynamic)));
            }
            switch (type) {
                case "VarGlobal":
                    return inverted != GDInstructionOperands.compare(this.numericVariable(this.game, this.indexedPath((parameters[0] as dynamic))), (parameters[1] as dynamic), this.number((parameters[2] as dynamic)));
                case "NumberVariable":
                case "BuiltinCommonInstructions::CompareNumbers":
                    return inverted != GDInstructionOperands.compare(this.number((parameters[0] as dynamic)), (parameters[1] as dynamic), this.number((parameters[2] as dynamic)));
                case "BehaviorActivated":
                    return inverted != this.state.enabled(this.target((parameters[0] as dynamic)), jstr(this.arguments.getOrDefault((parameters[1] as dynamic), (parameters[1] as dynamic))));
                case "Speed":
                case "Vitesse":
                    return inverted != GDInstructionOperands.compare(this.state.eventForces.speed(this.target((parameters[0] as dynamic))), (parameters[1] as dynamic), this.number((parameters[2] as dynamic)));
                case "MouseButtonPressed":
                    return inverted != this.state.pointerDown();
                case "IsCursorOnObject":
                    return inverted != this.state.hovered(this.target((parameters[0] as dynamic)), this.util.MouseX(), this.util.MouseY());
                case "CompareObjectText":
                case "TextObject::String":
                    return inverted != GDInstructionOperands.compare((this.target((parameters[0] as dynamic)).Text_Method().compareTo(this.text((parameters[2] as dynamic)))).toDouble(), (parameters[1] as dynamic), 0.0);
                case "VarObjet":
                    final GDGameLayer layer = this.target((parameters[0] as dynamic));
                    final String path = this.indexedPath((parameters[1] as dynamic));
                    final dynamic current = (this.variables.has(layer.gdObject, path) ? this.variables.get(layer.gdObject, path) : 0);
                    final String numericText = jstr(current).trim();
                    final double number = (numericText.isEmpty ? 0.0 : Double.parseDouble(numericText));
                    return inverted != GDInstructionOperands.compare(number, (parameters[2] as dynamic), this.number((parameters[3] as dynamic)));
                case "VariableChildExists2":
                    if (this.arguments.containsKey((parameters[0] as dynamic))) {
                        return inverted != this.variables.has(this.arguments.get((parameters[0] as dynamic)), this.text((parameters[1] as dynamic)));
                    }
                    break;
                case "BooleanVariable":
                    if (parameters[0]!.contains("[")) {
                        return inverted != (JBox.equals(true, this.variables.get(this.scene, this.indexedPath((parameters[0] as dynamic)))) == this.truth((parameters[1] as dynamic)));
                    }
                    if (this.arguments.containsKey((parameters[0] as dynamic))) {
                        return inverted != (this.truth(jstr(this.arguments.get((parameters[0] as dynamic)))) == this.truth((parameters[1] as dynamic)));
                    }
                    if (this.hasBehaviorField((parameters[0] as dynamic))) {
                        return inverted != (JBox.equals(true, this.behaviorField((parameters[0] as dynamic))) == this.truth((parameters[1] as dynamic)));
                    }
                    break;
                case "StringVariable":
                    if (this.arguments.containsKey((parameters[0] as dynamic)) || this.hasBehaviorField((parameters[0] as dynamic))) {
                        final dynamic source = (this.arguments.containsKey((parameters[0] as dynamic)) ? this.arguments.get((parameters[0] as dynamic)) : this.behaviorField((parameters[0] as dynamic)));
                        return inverted != GDInstructionOperands.compare((jstr(source).compareTo(this.text((parameters[2] as dynamic)))).toDouble(), (parameters[1] as dynamic), 0.0);
                    }
                    break;
                case "CompareArgumentAsString":
                    final String argument = jstr(this.arguments.getOrDefault(this.text((parameters[0] as dynamic)), ""));
                    return inverted != GDInstructionOperands.compare((argument.compareTo(this.text((parameters[2] as dynamic)))).toDouble(), (parameters[1] as dynamic), 0.0);
                case "TiledSpriteObject::Opacity":
                    return inverted != GDInstructionOperands.compare(this.target((parameters[0] as dynamic)).gdObject.opacity, (parameters[1] as dynamic), this.number((parameters[2] as dynamic)));
                case "SceneVariableAsBoolean":
                    return inverted != (JBox.equals(true, this.variables.get(this.scene, (parameters[0] as dynamic))) == this.truth((parameters[1] as dynamic)));
                case "DepartScene":
                    return inverted != this.state.sceneStarted;
                case "KeyFromTextPressed":
                    return inverted != this.state.held(this.text((parameters[1] as dynamic)));
                case "KeyFromTextReleased":
                    return inverted != this.state.justReleased(this.text((parameters[1] as dynamic)));
                case "CollisionNP":
                    return inverted != this.collides((parameters[0] as dynamic), (parameters[1] as dynamic));
                case "FlippableCapability::FlippableBehavior::FlippedY":
                case "FlippedY":
                    return inverted != (this.target((parameters[0] as dynamic)).gdObject.scaleY < 0.0);
                case "FlippableCapability::FlippableBehavior::FlippedX":
                case "FlippedX":
                    return inverted != (this.target((parameters[0] as dynamic)).gdObject.scaleX < 0.0);
                case "Distance":
                    final double dx = this.number(jstr(parameters[0]) + ".CenterX()") - this.number(jstr(parameters[1]) + ".CenterX()");
                    final double dy = this.number(jstr(parameters[0]) + ".CenterY()") - this.number(jstr(parameters[1]) + ".CenterY()");
                    return inverted != (JMath.hypot(dx, dy) <= this.number((parameters[2] as dynamic)));
                case "ObjectVariableAsBoolean":
                    final dynamic flag = this.variables.get(this.target((parameters[0] as dynamic)).gdObject, (parameters[1] as dynamic));
                    return inverted != (JBox.equals(true, flag) == this.truth((parameters[2] as dynamic)));
                case "PosX":
                case "PosY":
                    final double position = this.number(jstr(parameters[0]) + "." + type.substring(3) + "()");
                    return inverted != GDInstructionOperands.compare(position, (parameters[1] as dynamic), this.number((parameters[2] as dynamic)));
                case "BoundingBoxCenterX":
                case "BoundingBoxLeft":
                case "BoundingBoxRight":
                case "BoundingBoxCenterY":
                case "BoundingBoxTop":
                case "BoundingBoxBottom":
                    return inverted != GDInstructionOperands.compare(GDInstructionOperands.property(this.target((parameters[0] as dynamic)).gdObject, type), (parameters[1] as dynamic), this.number((parameters[2] as dynamic)));
                case "PickedInstancesCount":
                    return inverted != GDInstructionOperands.compare((this.layers((parameters[0] as dynamic)).size()).toDouble(), (parameters[1] as dynamic), this.number((parameters[2] as dynamic)));
                case "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle":
                    return inverted != this.scene.instructions.platforms.moving(this.target((parameters[0] as dynamic)));
                case "PlatformBehavior::CanJump":
                    return inverted != this.state.platforms.canJump(this.target((parameters[0] as dynamic)));
                case "PlatformBehavior::IsJumping":
                    return inverted != this.state.platforms.jumping(this.target((parameters[0] as dynamic)));
                case "GetArgumentAsBoolean":
                    return inverted != this.truth(jstr(this.arguments.get(GDInstructionOperands.unquote((parameters[0] as dynamic)))));
                default:
                    break;
            }
            if ((type == "LayerVisible")) {
                final GDGameLayer layer = this.target("Object");
                return inverted != (layer.isVisible() && (layer.gdObject.gdLayerName == this.text((parameters[1] as dynamic))));
            }
            if ((type == "Visible")) {
                return inverted != this.target((parameters[0] as dynamic)).isVisible();
            }
            if ((type == "SourisX") || (type == "SourisY")) {
                final String layer = this.text((parameters[3] as dynamic));
                final double coordinate = (((type == "SourisX") ? jint(this.util.MouseX() + (this.state.cameraLeft(layer) as int)) : jint(this.util.MouseY() + (this.state.cameraTop(layer) as int)))).toDouble();
                return inverted != GDInstructionOperands.compare(coordinate, (parameters[1] as dynamic), this.number((parameters[2] as dynamic)));
            }
            if ((type == "SourisBouton")) {
                return inverted != this.state.touchStarted;
            }
            if ((type == "Egal")) {
                return inverted != GDInstructionOperands.compare(this.number((parameters[0] as dynamic)), (parameters[1] as dynamic), this.number((parameters[2] as dynamic)));
            }
            final int property = JString.lastIndexOf(type, "::Property");
            if (property > 0) {
                final String name = this.propertyPath(jstr(this.arguments.get((parameters[1] as dynamic))), type.substring(jint(property + 10)));
                final dynamic value = this.variables.get(this.target((parameters[0] as dynamic)).gdObject, name);
                if (parameters.length == 2) {
                    return inverted != JBox.equals(true, value);
                }
                if ((value is String)) {
                    return inverted != GDInstructionOperands.compare(((value).compareTo(this.text((parameters[3] as dynamic)))).toDouble(), (parameters[2] as dynamic), 0.0);
                }
                return inverted != GDInstructionOperands.compare(JBox.doubleValue(((value as num))), (parameters[2] as dynamic), this.number((parameters[3] as dynamic)));
            }
            if (type.startsWith(jstr(this.extension) + "::")) {
                return inverted != JBox.equals(true, this.dispatch(type, parameters));
            }
            if (("VarScene" == type)) {
                if (parameters[0]!.endsWith("]")) {
                    return inverted != GDInstructionOperands.compare(this.number((parameters[0] as dynamic)), (parameters[1] as dynamic), this.number((parameters[2] as dynamic)));
                }
                final String path = this.indexedPath((parameters[0] as dynamic));
                final dynamic left = (this.variables.has(this.scene, path) ? this.variables.get(this.scene, path) : 0);
                return inverted != GDInstructionOperands.compare(JBox.doubleValue(((left as num))), (parameters[1] as dynamic), this.number((parameters[2] as dynamic)));
            }
            if (("Angle" == type)) {
                final GDGameLayer layer = jJavaCast<GDGameLayer>(this.arguments.get((parameters[0] as dynamic)));
                return inverted != GDInstructionOperands.compare((layer.gdObject.Angle_Method()).toDouble(), (parameters[1] as dynamic), this.number((parameters[2] as dynamic)));
            }
            final GDInstruction instruction = GDInstruction(this.scene, this.game, List<BasicArrayList?>.filled(0, null), type, inverted, parameters);
            instruction.arguments.putAll(this.arguments);
            return instruction.execute();
        }
        

        bool truth(String value) {
            return ("true".toLowerCase() == value.toLowerCase()) || ("yes".toLowerCase() == value.toLowerCase()) || ("1" == value);
        }
        

        bool overlap(dynamic a, GDGameLayer b) {
            return !identical(a, b) && a.gdObject.X() < b.gdObject.X2() && a.gdObject.X2() > b.gdObject.X() && a.gdObject.Y() < b.gdObject.Y2() && a.gdObject.Y2() > b.gdObject.Y();
        }
        

        bool collides(String first, String second) {
            if (!this.arguments.containsKey(first)) {
                return false;
            }
            final GDGameLayer a = this.target(first);
            for (GDGameLayer b in jiterate<GDGameLayer>(this.layers(second))) {
                if (this.overlap(a, b)) {
                    return true;
                }
            }
            return false;
        }
        

        void separate(dynamic a, GDGameLayer b) {
            if (!this.overlap(a, b)) {
                return;
            }
            final int left = jint(b.gdObject.X() - (a.gdObject.X2() as int));
            final int right = jint(b.gdObject.X2() - (a.gdObject.X() as int));
            final int top = jint(b.gdObject.Y() - (a.gdObject.Y2() as int));
            final int bottom = jint(b.gdObject.Y2() - (a.gdObject.Y() as int));
            final int dx = (jint((left).abs()) < jint((right).abs()) ? left : right);
            final int dy = (jint((top).abs()) < jint((bottom).abs()) ? top : bottom);
            final bool horizontal = jint((dx).abs()) < jint((dy).abs());
            a.setPosition(jint(a.gdObject.X() + ((horizontal ? dx : 0))), jint(a.gdObject.Y() + ((horizontal ? 0 : dy))), a.getZP());
            a.updateGDObject(0);
        }
        

        GDGameLayer target(dynamic name) {
            final dynamic value = this.arguments.get(name);
            if (!((value is GDGameLayer))) {
                throw JException('IllegalArgumentException', "Missing object " + jstr(name));
            }
            return (value as GDGameLayer);
        }
        

        String propertyPath(String behavior, String property) {
            return "__behavior." + jstr(behavior) + "." + jstr(property);
        }
        

        void defaultValue(String key, String type, String value) {
            final String path = this.propertyPath(jstr(this.arguments.get("Behavior")), key);
            final GDGameLayer owner = this.target("Object");
            if (!this.variables.has(owner.gdObject, path)) {
                dynamic initial;
                if ((type == "Number")) {
                    initial = (value.isEmpty ? 0.0 : Double.parseDouble(JString.replace(value, 44, 46)));
                } else if ((type == "Boolean")) {
                    initial = Boolean.parseBoolean(value);
                } else {
                    initial = value;
                }
                this.variables.set(owner.gdObject, path, initial);
            }
        }
        

        String fieldPath(String key) {
            return this.propertyPath(jstr(this.arguments.get("Behavior")), key);
        }
        

        bool hasBehaviorField(String key) {
            return this.arguments.containsKey("Behavior") && (this.arguments.get("Object") is GDGameLayer) && this.variables.has(this.target("Object").gdObject, this.fieldPath(key));
        }
        

        Object behaviorField(String key) {
            return this.variables.get(this.target("Object").gdObject, this.fieldPath(key));
        }
        

        @override
        String text(covariant String value) {
            final String expression = value.trim();
            if (!this.arguments.containsKey(expression) && this.hasBehaviorField(expression)) {
                final dynamic field = this.behaviorField(expression);
                if ((field is String)) {
                    return field;
                }
            }
            final int dot = JString.indexOf(expression, 46);
            final int separator = JString.indexOf(expression, "::");
            if (dot > 0 && separator > dot && expression.endsWith("()") && JString.indexOf(expression, 40) == expression.length - 2 && (this.arguments.get(expression.substring(0, dot)) is GDGameLayer) && JString.indexOf(expression, 32) < 0 && JString.indexOf(expression, 43) < 0) {
                return jstr(this.property(JString.replace(expression, "::this.gdUtil.", "::")));
            }
            return super.text(value);
        }
        

        @override
        dynamic property([dynamic p0 = jnone, dynamic p1 = jnone]) {
            if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<String>(p0)) {
                return this.property$1(p0);
            }
            if (!identical(p1, jnone) && jMatchesJavaReference<String>(p1)) {
                return this.property$2(p0, p1);
            }
            throw JException('NoSuchMethodError', 'property');
        }

        dynamic property$2(covariant dynamic p0, covariant dynamic p1) {
            return super.property(p0, p1);
        }

        Object property$1(String expression) {
            final int dot = JString.indexOf(expression, 46);
            final int marker = JString.indexOf(expression, "::");
            final String name = expression.substring(jint(dot + 1), marker);
            final String behavior = jstr(this.arguments.getOrDefault(name, name));
            final GDGameLayer owner = this.target(expression.substring(0, dot));
            final String member = expression.substring(jint(marker + 2), expression.length - 2);
            if (("PlayingCard" == behavior) || (("Behavior" == name) && ("PlayingCard" == this.behaviorType))) {
                if (("Value" == member) || ("SuiteId" == member) || ("Id" == member)) {
                    return GDInstructionOperands.cardNumber(this.cardId(owner, behavior), member);
                }
            }
            if ((member == "MaxSpeed")) {
                return this.state.platforms.maximumSpeed(owner);
            }
            if (member.startsWith("Property")) {
                return this.variables.get(owner.gdObject, this.propertyPath(behavior, member.substring(8)));
            }
            final String type = (("Behavior" == name) && !this.behaviorType.isEmpty ? this.behaviorType : behavior);
            final GDNode node = this.game.extensionNode(jstr(this.extension) + "__" + jstr(type) + "__" + jstr(member) + "GDNode", this.registry);
            node.processExtensionParams(<Object?>[this, owner, behavior], jTagJavaArray('INT', List<int>.filled(3, 0)), jTagJavaArray('LONG', List<int>.filled(3, 0)), jTagJavaArray('FLOAT', List<double>.filled(3, 0.0)));
            return node.getReturnValue();
        }
        

        @override
        double number(dynamic source) {
            final String expression = JString.replace(JString.replace(source.trim(), "::this.gdUtil.", "::"), "this.gdUtil.", "");
            if (expression.startsWith("PlayingCard::")) {
                return super.number(expression);
            }
            if (this.hasBehaviorField(expression) && (this.behaviorField(expression) is num)) {
                return JBox.doubleValue((jJavaCast<num>(this.behaviorField(expression))));
            }
            if (expression.startsWith("Inventories[")) {
                return super.number(this.structurePath(expression));
            }
            if (expression.startsWith("round(") && expression.endsWith(")")) {
                return (JMath.round(this.number(expression.substring(6, expression.length - 1)))).toDouble();
            }
            if (expression.startsWith("RandomFloatInRange(") && expression.endsWith(")")) {
                final String args = expression.substring(19, expression.length - 1);
                final int split = GDInstructionOperands.operator(args, ",");
                return this.util.RandomFloatInRange(this.number(args.substring(0, split)), this.number(args.substring(jint(split + 1))));
            }
            if (expression.startsWith("max(") && expression.endsWith(")")) {
                final String args = expression.substring(4, expression.length - 1);
                final int split = GDInstructionOperands.operator(args, ",");
                return JMath.maxDouble(this.number(args.substring(0, split)), this.number(args.substring(jint(split + 1))));
            }
            final int dot = JString.indexOf(expression, 46);
            if (dot > 0 && JString.indexOf(expression, "::") > dot && (this.arguments.get(expression.substring(0, dot)) is GDGameLayer) && expression.endsWith("()") && JString.indexOf(expression, 40) == expression.length - 2 && JString.indexOf(expression, 42) < 0 && JString.indexOf(expression, 47) < 0 && JString.indexOf(expression, 43) < 0 && JString.indexOf(expression, 45) < 0) {
                return JBox.doubleValue((jJavaCast<num>(this.property(expression))));
            }
            return super.number(expression);
        }
        

        void paintColor(GDPrimitiveDrawing drawing, String color, int alpha) {
            final int first = JString.indexOf(color, 59);
            final int last = JString.lastIndexOf(color, 59);
            final int rgb = jint(Integer.parseInt(color.substring(0, first)) * 65536 + (Integer.parseInt(color.substring(jint(first + 1), last)) * 256 as int) + (Integer.parseInt(color.substring(jint(last + 1))) as int));
            drawing.addFillColor(BasicColorFactory.getInstance().createInstanceA(jint(alpha << 24), rgb));
        }
        

        void draw(String kind, List<String?> args) {
            final GDPrimitiveDrawing drawing = (this.target((args[0] as dynamic)).primitiveDrawing as GDPrimitiveDrawing);
            switch (kind) {
                case "FillOpacity":
                    this.opacity = JMath.toInt32(this.number((args[2] as dynamic)));
                    return;
                case "OutlineOpacity":
                    this.outlineOpacity = JMath.toInt32(this.number((args[2] as dynamic)));
                    return;
                case "OutlineSize":
                    this.outlineWidth = JMath.toInt32(this.number((args[2] as dynamic)));
                    return;
                case "FillColor":
                    this.fillColor = this.color((args[1] as dynamic));
                    return;
                case "OutlineColor":
                    this.outlineColor = this.color((args[1] as dynamic));
                    return;
                case "Rectangle":
                    final int x = JMath.toInt32(this.number((args[1] as dynamic)));
                    final int y = JMath.toInt32(this.number((args[2] as dynamic)));
                    final int right = JMath.toInt32(this.number((args[3] as dynamic)));
                    final int bottom = JMath.toInt32(this.number((args[4] as dynamic)));
                    final int border = this.outlineWidth;
                    if (border > 0) {
                        this.paintColor(drawing, this.outlineColor, this.outlineOpacity);
                        drawing.addFillRectangle(x, y, right, bottom);
                    }
                    this.paintColor(drawing, this.fillColor, this.opacity);
                    drawing.addFillRectangle(jint(x + border), jint(y + border), jint(right - border), jint(bottom - border));
                    return;
                case "Circle":
                    final int cx = JMath.toInt32(this.number((args[1] as dynamic)));
                    final int cy = JMath.toInt32(this.number((args[2] as dynamic)));
                    final int radius = JMath.toInt32(this.number((args[3] as dynamic)));
                    this.paintColor(drawing, this.fillColor, this.opacity);
                    for (int row = jint(-radius); row <= radius; row = jint(row + 1)) {
                        final int chord = JMath.toInt32(JMath.sqrt((radius).toDouble() * (radius).toDouble() - (row).toDouble() * (row).toDouble()));
                        drawing.addFillRectangle(jint(cx - chord), jint(cy + row), jint(cx + chord + 1), jint(cy + row + 1));
                    }
                    return;
                default:
                    throw JException('UnsupportedOperationException', "Primitive drawing " + jstr(kind));
            }
        }
        

        String color(String arg) {
            return (arg.contains("::") ? jstr(this.property(JString.replace(arg, "::this.gdUtil.", "::"))) : this.text(arg));
        }
        

        void action(String type, bool inverted, List<String?> parameters) {
            if (this.receiverDeleted) {
                return;
            }
            switch (type) {
                case "PlayingCard::PlayingCard::SetCardId":
                    this.setCardId(this.target((parameters[0] as dynamic)), jstr(this.arguments.getOrDefault((parameters[1] as dynamic), (parameters[1] as dynamic))), this.number((parameters[2] as dynamic)));
                    return;
                case "Tween::TweenBehavior::AddObjectWidthTween2":
                case "Tween::TweenBehavior::AddObjectHeightTween2":
                    this.state.tweens.startSize(this.target((parameters[0] as dynamic)), this.text((parameters[2] as dynamic)), type.endsWith("WidthTween2"), this.number((parameters[3] as dynamic)), this.text((parameters[4] as dynamic)), this.state.sceneTime(), JMath.toInt64((1000.0 * this.number((parameters[5] as dynamic)))), this.truth((parameters[6] as dynamic)));
                    return;
                case "TextObject::ChangeColor":
                    this.target((parameters[0] as dynamic)).textStyle().color = GDRichText.rgb(this.text((parameters[1] as dynamic)));
                    return;
                case "TextObject::ShowShadow":
                    this.target((parameters[0] as dynamic)).textStyle().shadow = ("yes" == (parameters[1] as dynamic)) || Boolean.parseBoolean((parameters[1] as dynamic));
                    return;
                case "TextObject::SetOutline":
                    final GDRichText outline = this.target((parameters[0] as dynamic)).textStyle();
                    outline.outline = GDRichText.rgb(this.text((parameters[1] as dynamic)));
                    outline.outlineWidth = JMath.toInt32(this.number((parameters[2] as dynamic)));
                    return;
                case "TextObject::SetShadow":
                    final GDRichText shadow = this.target((parameters[0] as dynamic)).textStyle();
                    shadow.shadowColor = GDRichText.rgb(this.text((parameters[1] as dynamic)));
                    shadow.distance = JMath.toInt32(this.number((parameters[3] as dynamic)));
                    shadow.direction = this.number((parameters[4] as dynamic));
                    return;
                case "TextObject::Text::SetFontSize":
                    this.target((parameters[0] as dynamic)).textStyle().size = JMath.maxInt(1, JMath.toInt32(this.number((parameters[2] as dynamic))));
                    return;
                case "TextObject::String":
                    final GDGameLayer label = this.target((parameters[0] as dynamic));
                    final String content = this.text((parameters[2] as dynamic));
                    label.setText((("+" == (parameters[1] as dynamic)) ? jstr(label.Text_Method()) + jstr(content) : content));
                    return;
                case "TiledSpriteObject::Opacity":
                case "SetX":
                case "SetY":
                    final String eventAction = ((type == "SetX") ? "MettreX" : ((type == "SetY") ? "MettreY" : ((type == "TiledSpriteObject::Opacity") ? "Opacity" : type)));
                    final List<String?> actionArgs = Arrays.copyOf(parameters, parameters.length);
                    if ((type == "SetX") || (type == "SetY")) {
                        actionArgs[2] = jdstr(this.number((parameters[2] as dynamic)));
                    }
                    final GDInstruction action = GDInstruction(this.scene, this.game, List<BasicArrayList?>.filled(0, null), eventAction, false, actionArgs);
                    action.arguments.putAll(this.arguments);
                    action.execute();
                    return;
                case "RotateTowardAngle":
                    final GDGameLayer turning = this.target((parameters[0] as dynamic));
                    final double difference = JMath.IEEEremainder(this.number((parameters[1] as dynamic)) - (turning.gdObject.Angle_Method()).toDouble(), 360.0);
                    final double speedLimit = (this.number((parameters[2] as dynamic))).abs();
                    final double maxTurn = (speedLimit == 0.0 ? 180.0 : speedLimit * this.util.TimeDelta());
                    this.state.eventForces.rotate(turning, JMath.maxDouble(-maxTurn, JMath.minDouble(maxTurn, difference)));
                    return;
                case "SetAngle":
                    final GDGameLayer rotated = this.target((parameters[0] as dynamic));
                    rotated.gdObject.setAngle(jshort(JMath.round(this.number((parameters[2] as dynamic)))), rotated);
                    return;
                case "AddForceTowardPosition":
                case "RotateTowardPosition":
                    final GDGameLayer aimed = this.target((parameters[0] as dynamic));
                    final double dx = this.number((parameters[1] as dynamic)) - (aimed.gdObject.CenterX()).toDouble();
                    final double dy = this.number((parameters[2] as dynamic)) - (aimed.gdObject.CenterY()).toDouble();
                    if (dx == 0.0 && dy == 0.0) {
                        return;
                    }
                    final double direction = JMath.toDegrees(JMath.atan2(dy, dx));
                    if (("AddForceTowardPosition" == type)) {
                        this.state.eventForces.add(aimed, direction, this.number((parameters[3] as dynamic)));
                    } else {
                        final double current = (aimed.gdObject.Angle_Method()).toDouble();
                        final double speed = (this.number((parameters[3] as dynamic))).abs();
                        final double limit = (speed == 0.0 ? 180.0 : speed * this.util.TimeDelta());
                        final double turn = JMath.IEEEremainder(direction - current, 360.0);
                        aimed.gdObject.setAngle(jshort(JMath.round(current + JMath.maxDouble(-limit, JMath.minDouble(limit, turn)))), aimed);
                    }
                    return;
                case "AddForceAL":
                    this.state.eventForces.add(this.target((parameters[0] as dynamic)), this.number((parameters[1] as dynamic)), this.number((parameters[2] as dynamic)));
                    return;
                case "ClearForces":
                case "Arreter":
                    this.state.eventForces.stop(this.target((parameters[0] as dynamic)));
                    return;
                case "SetNumberVariable":
                    if (this.hasBehaviorField((parameters[0] as dynamic))) {
                        this.assign(this.target("Object").gdObject, this.fieldPath((parameters[0] as dynamic)), (parameters[1] as dynamic), (parameters[2] as dynamic));
                        return;
                    }
                    this.assign((parameters[0] as dynamic), (parameters[1] as dynamic), (parameters[2] as dynamic));
                    return;
                case "SetBooleanVariable":
                    if (this.hasBehaviorField((parameters[0] as dynamic))) {
                        this.variables.set(this.target("Object").gdObject, this.fieldPath((parameters[0] as dynamic)), this.truth((parameters[1] as dynamic)));
                        return;
                    }
                    break;
                case "SetStringVariable":
                    if (!this.hasBehaviorField((parameters[0] as dynamic)) && ("=" == (parameters[1] as dynamic))) {
                        this.variables.set(this.scene, this.indexedPath((parameters[0] as dynamic)), this.text((parameters[2] as dynamic)));
                        return;
                    }
                    if (this.hasBehaviorField((parameters[0] as dynamic))) {
                        final String prefix = (("+" == (parameters[1] as dynamic)) ? jstr(this.behaviorField((parameters[0] as dynamic))) : "");
                        this.variables.set(this.target("Object").gdObject, this.fieldPath((parameters[0] as dynamic)), jstr(prefix) + jstr(this.text((parameters[2] as dynamic))));
                        return;
                    }
                    break;
                case "PlaySound":
                    this.game.playExtensionSound((parameters[1] as dynamic));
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
                    final String operation = (("CopyArgumentToVariable" == type) ? "CopyArgumentToVariable2" : type);
                    final bool copyOut = (type == "CopyVariableToArgument") || (type == "CopyVariableToArgument2");
                    final List<String?> operands = (copyOut ? <String?>[(parameters[0] as dynamic), this.indexedPath((parameters[1] as dynamic))] : parameters);
                    final GDInstruction instruction = GDInstruction(this.scene, this.game, List<BasicArrayList?>.filled(0, null), operation, false, operands);
                    instruction.arguments.putAll(this.arguments);
                    instruction.execute();
                    return;
                case "ResetTimer":
                    this.state.resetTimer(this.text((parameters[1] as dynamic)));
                    return;
                case "RemoveTimer":
                    this.state.removeTimer(this.text((parameters[1] as dynamic)));
                    return;
                case "ModVarGlobal":
                    this.assign(this.game, this.indexedPath((parameters[0] as dynamic)), (parameters[1] as dynamic), (parameters[2] as dynamic));
                    return;
                case "ModVarGlobalTxt":
                    {
                        final String path = this.indexedPath((parameters[0] as dynamic));
                        final String before = (("+" == (parameters[1] as dynamic)) && this.variables.has(this.game, path) ? jToString(this.variables.get(this.game, path)) : "");
                        this.variables.set(this.game, path, jstr(before) + jstr(this.text((parameters[2] as dynamic))));
                        return;
                    }
                case "SetGlobalVariableAsBoolean":
                    this.variables.set(this.game, this.indexedPath((parameters[0] as dynamic)), this.truth((parameters[1] as dynamic)));
                    return;
                case "ResetObjectTimer":
                    this.state.resetObjectTimer(this.target((parameters[0] as dynamic)), this.text((parameters[1] as dynamic)));
                    return;
                case "RemoveObjectTimer":
                    this.state.removeObjectTimer(this.target((parameters[0] as dynamic)), this.text((parameters[1] as dynamic)));
                    return;
                case "SetReturnBoolean":
                    this.returned = this.truth((parameters[0] as dynamic));
                    this.hasReturn = true;
                    return;
                case "SetReturnString":
                    this.returned = this.text((parameters[0] as dynamic));
                    this.hasReturn = true;
                    return;
                case "EnableEffect":
                case "SetEffectStringParameter":
                    final GDInstruction effect = GDInstruction(this.scene, this.game, List<BasicArrayList?>.filled(0, null), type, false, parameters);
                    effect.arguments.putAll(this.arguments);
                    effect.execute();
                    return;
                case "SetSceneVariableAsBoolean":
                    this.variables.set(this.scene, this.indexedPath((parameters[0] as dynamic)), this.truth((parameters[1] as dynamic)));
                    return;
                case "Create":
                    final String name = parameters[1]!;
                    if (!this.factories.containsKey(name)) {
                        throw JException('IllegalArgumentException', "No creation binding for " + jstr(name));
                    }
                    final GDGameLayer created = this.factories.get(name).create(this.state, JMath.toInt32(this.number((parameters[2] as dynamic))), JMath.toInt32(this.number((parameters[3] as dynamic))), this.text((parameters[4] as dynamic)));
                    this.layers(name).add(created);
                    this.select(name, created);
                    return;
                case "ChangeWidth":
                case "ChangeHeight":
                    final GDGameLayer target = this.target((parameters[0] as dynamic));
                    final int size = JMath.toInt32(this.number((parameters[2] as dynamic)));
                    if (!("=" == (parameters[1] as dynamic))) {
                        throw JException('UnsupportedOperationException', jstr(type) + " " + jstr(parameters[1]));
                    }
                    target.gdObject.updateSize(((type == "ChangeWidth") ? size : target.gdObject.width), ((type == "ChangeHeight") ? size : target.gdObject.height));
                    target.updateSize();
                    return;
                case "Delete":
                    for (GDGameLayer anyType in jiterate<GDGameLayer>(this.layers((parameters[0] as dynamic)))) {
                        if (!anyType.isDestroyed()) {
                            anyType.setDestroyed(true);
                        }
                    }
                    this.layers((parameters[0] as dynamic)).clear();
                    if (("Object" == (parameters[0] as dynamic)) && this.arguments.containsKey("Behavior")) {
                        this.receiverDeleted = true;
                    }
                    this.arguments.remove((parameters[0] as dynamic));
                    return;
                case "TopDownMovementBehavior::SimulateLeftKey":
                case "TopDownMovementBehavior::SimulateRightKey":
                case "TopDownMovementBehavior::SimulateUpKey":
                case "TopDownMovementBehavior::SimulateDownKey":
                    this.state.topDown.control(this.target((parameters[0] as dynamic)), type.substring(jint(JString.indexOf(type, "::Simulate") + 10), type.length - 3));
                    return;
                case "PlatformBehavior::SimulateRightKey":
                case "PlatformBehavior::SimulateLeftKey":
                    this.state.platforms.control(this.target((parameters[0] as dynamic)), (type.endsWith("RightKey") ? "Right" : "Left"));
                    return;
                case "PlatformBehavior::MaxSpeed":
                    this.state.platforms.setMaximumSpeed(this.target((parameters[0] as dynamic)), this.number((parameters[3] as dynamic)));
                    return;
                case "PlatformBehavior::IgnoreDefaultControls":
                    this.state.platforms.ignoreControls(this.target((parameters[0] as dynamic)), this.truth((parameters[2] as dynamic)));
                    return;
                case "PlatformBehavior::ChangePlatformType":
                    this.state.platforms.jumpThrough(this.target((parameters[0] as dynamic)), ("Jumpthru" == this.text((parameters[2] as dynamic))));
                    return;
                case "SetBooleanObjectVariable":
                case "SetObjectVariableAsBoolean":
                    this.variables.set(this.target((parameters[0] as dynamic)).gdObject, (parameters[1] as dynamic), this.truth((parameters[2] as dynamic)));
                    return;
                case "SeparateFromObjects":
                    for (GDGameLayer other in jiterate<GDGameLayer>(this.layers((parameters[1] as dynamic)))) {
                        this.separate(this.target((parameters[0] as dynamic)), other);
                    }
                    return;
                case "SetStringObjectVariable":
                    final GDGameLayer ownerLayer = this.target((parameters[0] as dynamic));
                    final String fieldName = this.indexedPath((parameters[1] as dynamic));
                    final String prefix = (("+" == (parameters[2] as dynamic)) && this.variables.has(ownerLayer.gdObject, fieldName) ? jstr(this.variables.get(ownerLayer.gdObject, fieldName)) : "");
                    this.variables.set(ownerLayer.gdObject, fieldName, jstr(prefix) + jstr(this.text((parameters[3] as dynamic))));
                    return;
                case "SetNumberObjectVariable":
                case "ModVarObjet":
                    this.assign(this.target((parameters[0] as dynamic)).gdObject, (parameters[1] as dynamic), (parameters[2] as dynamic), (parameters[3] as dynamic));
                    return;
                default:
                    break;
            }
            if (type.startsWith("PrimitiveDrawing::")) {
                this.draw(type.substring("PrimitiveDrawing::".length), parameters);
                return;
            }
            if ((type == "Montre") || (type == "Cache") || (type == "Show") || (type == "Hide")) {
                this.target((parameters[0] as dynamic)).setVisible((type == "Montre") || (type == "Show"));
                return;
            }
            final int separator = JString.lastIndexOf(type, "::");
            if (separator > 0) {
                final String member = type.substring(jint(separator + 2));
                if (member.startsWith("SetProperty") && parameters.length == 3) {
                    final String behavior = jstr(this.arguments.getOrDefault((parameters[1] as dynamic), (parameters[1] as dynamic)));
                    final String path = this.propertyPath(behavior, member.substring("SetProperty".length));
                    this.variables.set(this.target((parameters[0] as dynamic)).gdObject, path, this.truth((parameters[2] as dynamic)));
                    return;
                }
                if (member.startsWith("SetProperty") && parameters.length == 4) {
                    final String behavior = jstr(this.arguments.getOrDefault((parameters[1] as dynamic), (parameters[1] as dynamic)));
                    final String path = this.propertyPath(behavior, member.substring("SetProperty".length));
                    final dynamic owner = this.target((parameters[0] as dynamic)).gdObject;
                    if ((this.variables.get(owner, path) is String)) {
                        this.variables.set(owner, path, this.text((parameters[3] as dynamic)));
                    } else {
                        this.assign(owner, path, (parameters[2] as dynamic), (parameters[3] as dynamic));
                    }
                    return;
                }
                if (parameters.length >= 4 && (parameters[2]! == "=")) {
                    final GDNode node = this.game.extensionNode(JString.replace(type, "::", "__") + "GDNode", this.registry);
                    final List<Object?> objects = <Object?>[this, this.target((parameters[0] as dynamic)), (parameters[1] as dynamic), this.number((parameters[3] as dynamic))];
                    node.processExtensionParams(objects, jTagJavaArray('INT', List<int>.filled(4, 0)), jTagJavaArray('LONG', List<int>.filled(4, 0)), jTagJavaArray('FLOAT', List<double>.filled(4, 0.0)));
                    return;
                }
            }
            if (type.startsWith(jstr(this.extension) + "::")) {
                this.dispatch(type, parameters);
                return;
            }
            throw JException('UnsupportedOperationException', "Extension action " + jstr(type));
        }
        

        void setResult(String expression) {
            this.result = this.number(expression);
        }
}

