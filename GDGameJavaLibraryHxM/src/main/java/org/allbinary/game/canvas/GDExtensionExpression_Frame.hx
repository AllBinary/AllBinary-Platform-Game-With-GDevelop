// Generated Code Do Not Modify
package org.allbinary.game.canvas;

//import java.lang.reflect.Array;
import jre.util.ArrayList;
import jre.util.Arrays;
import jre.util.HashMap;
import jre.util.Map;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRichText;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.util.BasicArrayList;
using StringTools;
using jre.lang.JavaStringMethods;

@:allow(org.allbinary.game.canvas) class GDExtensionExpression_Frame extends GDInstructionOperands {
    private final groups : HashMap<String, ArrayList<GDGameLayer>>;
    private final factories : HashMap<String, GDExtensionObjectList>;
    private var iterationCount : Int = 0;
    public function canContinue() : Bool {
        if (++this.iterationCount > 1000000) {
            throw new IllegalStateException("Extension loop did not finish");
        }
        return true;
    }

    // throws Exception
    public function repetitions(expression : String) : Int {
        return jre.lang.JavaMath.imax(0, jre.lang.JavaMath.d2i(this.number(expression)));
    }

    // throws Exception
    private function indexedPath(path : String) : String {
        var start : Int = path.indexOf(String.fromCharCode("[".code));
        if (start < 0) {
            return path;
        }
        final result : jre.lang.StringBuilder = new jre.lang.StringBuilder(path.substring(0, start));
        while (start >= 0) {
            final end : Int = path.indexOf(String.fromCharCode("]".code), start + 1);
            if (end < 0) {
                throw new IllegalArgumentException(path);
            }
            final key : String = path.substring(start + 1, end);
            if (StringTools.contains(key, "GetArgumentAsString(")) {
                result.appendChar(".".code).append(this.text(key));
            } else if (Std.isOfType(this.arguments.get(key), String)) {
                result.appendChar(".".code).append(this.arguments.get(key));
            } else {
                result.appendChar(".".code).append(jre.lang.JavaMath.d2i(this.number(key)));
            }
            start = path.indexOf(String.fromCharCode("[".code), end + 1);
            result.append(path, end + 1, (start < 0 ? path.length : start));
        }
        return Std.string(result);
    }

    private var result : Float = 0.0;
    private var returned : Any;
    private var hasReturn : Bool = false;
    private var receiverDeleted : Bool = false;
    private final registry : Any;
    public function new(scene : GDSceneGlobals, game : GDGlobals, registry : Any) {
        super(scene, game);
        this.groups = new HashMap();
        this.factories = new HashMap();
        this.returned = 0;
        this.extension = "";
        this.behaviorType = "";
        this.opacity = 255;
        this.outlineOpacity = 255;
        this.fillColor = "255;255;255";
        this.outlineColor = "0;0;0";
        this.registry = registry;
    }

    public function bind(name : String, value : Any) : Void {
        final layers : ArrayList<GDGameLayer> = new ArrayList();
        if (Std.isOfType(value, GDExtensionObjectList)) {
            final factory : GDExtensionObjectList = (cast value : GDExtensionObjectList);
            this.factories.put(name, factory);
            this.bind(name, factory.instances);
            return;
        }
        if (Std.isOfType(value, BasicArrayList)) {
            final group : BasicArrayList = (cast value : BasicArrayList);
            for (i in 0...Std.int(group.size())) {
                layers.add((cast group.get(i) : GDGameLayer));
            }
        } else if (jre.lang.JavaObject.isArray(value)) {
            for (jforeachN67889 in jre.lang.JavaIterable.of((cast value : haxe.ds.Vector<GDGameLayer>))) {
                var layer : GDGameLayer = jforeachN67889;
                if (layer != null) {
                    layers.add(layer);
                }
            }
        } else if (Std.isOfType(value, GDGameLayer)) {
            layers.add((cast value : GDGameLayer));
        } else {
            this.arguments.put(name, value);
            return;
        }
        this.groups.put(name, layers);
        if (!layers.isEmpty()) {
            this.select(name, layers.get(0));
        }
    }

    public function layers(name : String) : ArrayList<GDGameLayer> {
        if (!this.groups.containsKey(name)) {
            throw new IllegalArgumentException("No object argument " + name);
        }
        return this.groups.get(name);
    }

    public function snapshot(name : String) : ArrayList<GDGameLayer> {
        return new ArrayList(this.layers(name));
    }

    public function select(name : String, layer : GDGameLayer) : Void {
        this.arguments.put(name, layer);
    }

    // throws Exception
    public override function collect(name : String, list : ArrayList<GDGameLayer>) : Void {
        if (this.groups.containsKey(name)) {
            list.clear();
            if (Std.isOfType(this.arguments.get(name), GDGameLayer)) {
                list.add((cast this.arguments.get(name) : GDGameLayer));
            }
        } else {
            super.collect(name, list);
        }
    }

    // throws Exception
    public override function countInstances(name : String, picked : Bool) : Int {
        if (this.groups.containsKey(name)) {
            return this.groups.get(name).size();
        }
        return super.countInstances(name, picked);
    }

    // throws Exception
    public function childKeys(source : String) : ArrayList<String> {
        final keys : ArrayList<String> = new ArrayList();
        final container : Any = this.variables.get(this.scene, source);
        if (Std.isOfType(container, Map)) {
            for (jforeachN69698 in jre.lang.JavaIterable.of(((cast container : Map<Dynamic, Dynamic>)).keySet())) {
                var key : Any = jforeachN69698;
                keys.add(Std.string(key));
            }
        } else if (jre.lang.JavaClass.isArray(std.Type.getClass(container))) {
            for (i in 0...Std.int(jre.lang.reflect.JavaArray.getLength(container)
            )) {
                keys.add(Std.string(i));
            }
        }
        return keys;
    }

    // throws Exception
    public function bindChild(source : String, key : String, keyName : String, valueName : String) : Void {
        final container : Any = this.variables.get(this.scene, source);
        final child : Any = (Std.isOfType(container, Map) ? ((cast container : Map<Dynamic, Dynamic>)).get(key) : jre.lang.reflect.JavaArray.get(container, jre.lang.Integer.parseInt(key))
            );
        if (!(keyName.length == 0)) {
            this.arguments.put(keyName, key);
        }
        if (!(valueName.length == 0)) {
            this.arguments.put(valueName, child);
        }
    }

    // throws Exception
    public function animateClones() : Void {
        final source : GDGameLayer = this.target("Object");
        if (source.isDestroyed()) {
            return;
        }
        var shadows : GDShadowClones = this.state.shadows.get(source);
        if (shadows == null) {
            shadows = new GDShadowClones(source);
            this.state.shadows.put(source, shadows);
        }
        shadows.animate(this.state, this.factories.get("Clone"), jre.lang.JavaMath.d2i(this.number("ClonesCount")), jre.lang.JavaMath.d2i(this.number("FramesGap")), this.number("OpacityStart"), this.number("OpacityEnd"), this.number("ScaleEnd"), jre.lang.JavaObject.equals(true, this.behaviorField("MatchScaleX")), jre.lang.JavaObject.equals(true, this.behaviorField("MatchScaleY")), jre.lang.JavaObject.equals(true, this.behaviorField("MatchAngle")), jre.lang.JavaObject.equals(true, this.behaviorField("MatchAnimation")), jre.lang.JavaObject.equals(true, this.behaviorField("MatchAnimationFrame")), jre.lang.JavaObject.equals(true, this.behaviorField("MatchHorizontalFlip")), jre.lang.JavaObject.equals(true, this.behaviorField("MatchVerticalFlip")));
    }

    // throws Exception
    public function snapPointyGrid() : Void {
        final width : Float = this.number("CellWidth");
        final height : Float = this.number("CellHeight");
        if (width <= 0.0 || height <= 0.0) {
            return;
        }
        final offsetX : Float = this.number("OffsetX");
        final offsetY : Float = this.number("OffsetY");
        for (jforeachN71472 in jre.lang.JavaIterable.of(this.layers("Object"))) {
            var layer : GDGameLayer = jforeachN71472;
            final z : Float = (jre.lang.JavaNumber.toFloat(layer.gdObject.Y()) -offsetY) * 4.0 / (3.0 * height);
            final x : Float = (jre.lang.JavaNumber.toFloat(layer.gdObject.X()) -offsetX) / width - 0.5 * z;
            final y : Float = -x - z;
            var column : Float = Math.ffloor(x + 0.5);
            var row : Float = Math.ffloor(z + 0.5);
            final diagonal : Float = Math.ffloor(y + 0.5);
            final dx : Float = jre.lang.JavaMath.dabs(column - x);
            final dy : Float = jre.lang.JavaMath.dabs(diagonal - y);
            final dz : Float = jre.lang.JavaMath.dabs(row - z);
            if (dx > dy && dx > dz) {
                column = -diagonal - row;
            } else if (dy <= dz) {
                row = -column - diagonal;
            }
            final px : Int = (jre.lang.JavaMath.roundD((column + row * 0.5) * width + offsetX)).low;
            final py : Int = (jre.lang.JavaMath.roundD(row * 0.75 * height + offsetY)).low;
            layer.setPosition(px, py, layer.getZP());
            layer.updateGDObject(0);
        }
    }

    public function setNoiseFrequency() : Void {
        final name : String = this.extension + "/" + this.arguments.get("Name");
        this.state.noiseFrequencies.put(name, Std.parseFloat(Std.string(this.arguments.get("Frequency"))));
    }

    public function readNoiseFrequency() : Void {
        final name : String = this.extension + "/" + this.arguments.get("Name");
        this.result = jre.lang.JavaNumber.toFloat(this.state.noiseFrequencies.getOrDefault(name, 0.0));
    }

    public function assign(...args : Dynamic) : Dynamic {
        if (args.length == 3) {
            this.assign_String_String_String(args[0], args[1], args[2]);
            return null;
        }
        if (args.length == 4) {
            this.assign_Any_String_String_String(args[0], args[1], args[2], args[3]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: assign");
    }

    // throws Exception
    public function assign_String_String_String(path : String, op : String, source : String) : Void {
        this.assign(this.scene, this.indexedPath(path), op, source);
    }

    // throws Exception
    private function assign_Any_String_String_String(owner : Any, path : String, op : String, source : String) : Void {
        final right : Float = this.number(source);
        if (("=" == op)) {
            this.variables.set(owner, path, right);
            return;
        }
        final left : Float = (this.variables.has(owner, path) ? jre.lang.JavaObject.doubleValue(((cast this.variables.get(owner, path) : Dynamic))) : 0);
        switch (op) {
            case switchValue if (switchValue == "+"):
                this.variables.set(owner, path, left + right);
                
            case switchValue if (switchValue == "-"):
                this.variables.set(owner, path, left - right);
                
            case switchValue if (switchValue == "*"):
                this.variables.set(owner, path, left * right);
                
            case switchValue if (switchValue == "/"):
                this.variables.set(owner, path, left / right);
                
            default:
                throw new IllegalArgumentException("Assignment " + op);
        }
    }

    // throws Exception
    public function firstStep(event : String) : Bool {
        final layer : GDGameLayer = this.target("Object");
        final key : String = this.propertyPath(Std.string(this.arguments.get("Behavior")), "firstStep" + event);
        if (this.variables.has(layer.gdObject, key)) {
            return false;
        }
        this.variables.set(layer.gdObject, key, true);
        return true;
    }

    // throws Exception
    private function timerSeconds(params : haxe.ds.Vector<String>) : Float {
        return jre.lang.JavaNumber.toFloat(this.state.objectSeconds(this.target(params[0]), this.text(params[1])));
    }

    // throws Exception
    private function dispatch(type : String, parameters : haxe.ds.Vector<String>) : Any {
        final function_ : GDNode = this.game.extensionNode(StringTools.replace(type, "::", "__") + "GDNode", this.registry);
        final callerSlot : Bool = Std.isOfType(function_, GDExtensionExpression) && jre.lang.JavaNumber.promoted(type.indexOf("::") == type.lastIndexOf("::")) && parameters.length > ((cast function_ : GDExtensionExpression)).names.length && Std.isOfType(this.arguments.get(parameters[0]), GDGameLayer);
        final start : Int = (parameters.length > 0 && (parameters[0].isEmpty() || callerSlot) ? 1 : 0);
        final args : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy([for (index in 0...parameters.length + 1) null]);
        for (i in start...parameters.length) {
            final token : String = parameters[i];
            final dot : Int = token.indexOf(String.fromCharCode(".".code));
            if (this.factories.containsKey(token)) {
                args[i - start + 1] = this.factories.get(token);
            } else if (dot > 0 && Std.isOfType(this.arguments.get(token.substring(0, dot)), Map)) {
                args[i - start + 1] = this.variables.get(this.arguments.get(token.substring(0, dot)), token.substring(dot + 1));
            } else if (this.arguments.containsKey(token)) {
                args[i - start + 1] = this.arguments.get(token);
            } else if (Std.isOfType(function_, GDExtensionExpression) && ((cast function_ : GDExtensionExpression)).numericParameter(i - start + 1) && !(token.length == 0)) {
                args[i - start + 1] = this.number(token);
            } else if (StringTools.contains(token, "::")) {
                args[i - start + 1] = this.property(StringTools.replace(token, "::this.gdUtil.", "::"));
            } else {
                args[i - start + 1] = this.text(token);
            }
        }
        if (Std.isOfType(function_, GDExtensionExpression)) {
            final action : GDExtensionExpression = (cast function_ : GDExtensionExpression);
            final getterName : String = action.operatorGetter();
            if (!(getterName.length == 0) && args.length > 2 && parameters.length >= start + 2) {
                final operator_ : String = parameters[start];
                final operand : Float = this.number(parameters[start + 1]);
                final target : Int = action.names.length - 1;
                haxe.ds.Vector.blit(args, 3, args, 1, target - 1);
                var value : Float = operand;
                if (!("=" == operator_)) {
                    final getter : GDNode = this.game.extensionNode(getterName, this.registry);
                    getter.processExtensionParams(args, haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) 0.0]));
                    final previous : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaObject.doubleValue(((cast getter.getReturnValue() : Dynamic))));
                    switch (operator_) {
                        case switchValue if (switchValue == "+"):
                            value = previous + operand;
                            
                        case switchValue if (switchValue == "-"):
                            value = previous - operand;
                            
                        case switchValue if (switchValue == "*"):
                            value = previous * operand;
                            
                        case switchValue if (switchValue == "/"):
                            value = previous / operand;
                            
                        default:
                            throw new IllegalArgumentException("Unsupported operator " + operator_);
                    }
                }
                args[target] = value;
            }
        }
        function_.processExtensionParams(args, haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) 0.0]));
        return function_.getReturnValue();
    }

    // throws Exception
    public function condition(type : String, inverted : Bool, parameters : haxe.ds.Vector<String>) : Bool {
        if (this.receiverDeleted) {
            return false;
        }
        if (StringTools.startsWith(type, "PlayingCard::PlayingCard::Check")) {
            return inverted != this.checkCard(this.target(parameters[0]), type, Std.string(this.arguments.getOrDefault(parameters[1], parameters[1])), parameters[2]);
        }
        if (("GlobalVolume" == type)) {
            return inverted != GDInstructionOperands.compare(this.game.masterVolume(), parameters[1], this.number(parameters[2]));
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" == type) || ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" == type)) {
            return inverted != this.state.justSwitched(this.target(parameters[0]), StringTools.endsWith(type, "BeenChecked"));
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" == type)) {
            final button : GDGameLayer = this.target(parameters[0]);
            return inverted != (button.isVisible() && this.state.hovered(button, this.util.MouseX(), this.util.MouseY()));
        }
        if (("ObjectTimer" == type)) {
            return inverted != (this.timerSeconds(parameters) > this.number(parameters[2]));
        }
        if (("CompareObjectTimer" == type)) {
            return inverted != GDInstructionOperands.compare(this.timerSeconds(parameters), parameters[2], this.number(parameters[3]));
        }
        { final jcaseValue = type; var jcaseIndex = -1;
        if (jcaseIndex == -1 && (jcaseValue == "VarGlobal")) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == "NumberVariable")) jcaseIndex = 1;
        if (jcaseIndex == -1 && (jcaseValue == "BuiltinCommonInstructions::CompareNumbers")) jcaseIndex = 1;
        if (jcaseIndex == -1 && (jcaseValue == "BehaviorActivated")) jcaseIndex = 2;
        if (jcaseIndex == -1 && (jcaseValue == "Speed")) jcaseIndex = 3;
        if (jcaseIndex == -1 && (jcaseValue == "Vitesse")) jcaseIndex = 3;
        if (jcaseIndex == -1 && (jcaseValue == "MouseButtonPressed")) jcaseIndex = 4;
        if (jcaseIndex == -1 && (jcaseValue == "IsCursorOnObject")) jcaseIndex = 5;
        if (jcaseIndex == -1 && (jcaseValue == "CompareObjectText")) jcaseIndex = 6;
        if (jcaseIndex == -1 && (jcaseValue == "TextObject::String")) jcaseIndex = 6;
        if (jcaseIndex == -1 && (jcaseValue == "VarObjet")) jcaseIndex = 7;
        if (jcaseIndex == -1 && (jcaseValue == "VariableChildExists2")) jcaseIndex = 8;
        if (jcaseIndex == -1 && (jcaseValue == "BooleanVariable")) jcaseIndex = 9;
        if (jcaseIndex == -1 && (jcaseValue == "StringVariable")) jcaseIndex = 10;
        if (jcaseIndex == -1 && (jcaseValue == "CompareArgumentAsString")) jcaseIndex = 11;
        if (jcaseIndex == -1 && (jcaseValue == "TiledSpriteObject::Opacity")) jcaseIndex = 12;
        if (jcaseIndex == -1 && (jcaseValue == "SceneVariableAsBoolean")) jcaseIndex = 13;
        if (jcaseIndex == -1 && (jcaseValue == "DepartScene")) jcaseIndex = 14;
        if (jcaseIndex == -1 && (jcaseValue == "KeyFromTextPressed")) jcaseIndex = 15;
        if (jcaseIndex == -1 && (jcaseValue == "KeyFromTextReleased")) jcaseIndex = 16;
        if (jcaseIndex == -1 && (jcaseValue == "CollisionNP")) jcaseIndex = 17;
        if (jcaseIndex == -1 && (jcaseValue == "FlippableCapability::FlippableBehavior::FlippedY")) jcaseIndex = 18;
        if (jcaseIndex == -1 && (jcaseValue == "FlippedY")) jcaseIndex = 18;
        if (jcaseIndex == -1 && (jcaseValue == "FlippableCapability::FlippableBehavior::FlippedX")) jcaseIndex = 19;
        if (jcaseIndex == -1 && (jcaseValue == "FlippedX")) jcaseIndex = 19;
        if (jcaseIndex == -1 && (jcaseValue == "Distance")) jcaseIndex = 20;
        if (jcaseIndex == -1 && (jcaseValue == "ObjectVariableAsBoolean")) jcaseIndex = 21;
        if (jcaseIndex == -1 && (jcaseValue == "PosX")) jcaseIndex = 22;
        if (jcaseIndex == -1 && (jcaseValue == "PosY")) jcaseIndex = 22;
        if (jcaseIndex == -1 && (jcaseValue == "BoundingBoxCenterX")) jcaseIndex = 23;
        if (jcaseIndex == -1 && (jcaseValue == "BoundingBoxLeft")) jcaseIndex = 23;
        if (jcaseIndex == -1 && (jcaseValue == "BoundingBoxRight")) jcaseIndex = 23;
        if (jcaseIndex == -1 && (jcaseValue == "BoundingBoxCenterY")) jcaseIndex = 23;
        if (jcaseIndex == -1 && (jcaseValue == "BoundingBoxTop")) jcaseIndex = 23;
        if (jcaseIndex == -1 && (jcaseValue == "BoundingBoxBottom")) jcaseIndex = 23;
        if (jcaseIndex == -1 && (jcaseValue == "PickedInstancesCount")) jcaseIndex = 24;
        if (jcaseIndex == -1 && (jcaseValue == "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle")) jcaseIndex = 25;
        if (jcaseIndex == -1 && (jcaseValue == "PlatformBehavior::CanJump")) jcaseIndex = 26;
        if (jcaseIndex == -1 && (jcaseValue == "PlatformBehavior::IsJumping")) jcaseIndex = 27;
        if (jcaseIndex == -1 && (jcaseValue == "GetArgumentAsBoolean")) jcaseIndex = 28;
        switch (jcaseIndex) {
            case 0:
                return inverted != GDInstructionOperands.compare(this.numericVariable(this.game, this.indexedPath(parameters[0])), parameters[1], this.number(parameters[2]));
            case 1:
                return inverted != GDInstructionOperands.compare(this.number(parameters[0]), parameters[1], this.number(parameters[2]));
            case 2:
                return inverted != this.state.enabled(this.target(parameters[0]), Std.string(this.arguments.getOrDefault(parameters[1], parameters[1])));
            case 3:
                return inverted != GDInstructionOperands.compare(this.state.eventForces.speed(this.target(parameters[0])), parameters[1], this.number(parameters[2]));
            case 4:
                return inverted != this.state.pointerDown();
            case 5:
                return inverted != this.state.hovered(this.target(parameters[0]), this.util.MouseX(), this.util.MouseY());
            case 6:
                return inverted != GDInstructionOperands.compare(jre.lang.JavaObject.compareTo(this.target(parameters[0]).Text(), this.text(parameters[2])), parameters[1], 0);
            case 7:
                final layer : GDGameLayer = this.target(parameters[0]);
                final path : String = this.indexedPath(parameters[1]);
                final current : Any = (this.variables.has(layer.gdObject, path) ? this.variables.get(layer.gdObject, path) : 0);
                final numericText : String = StringTools.trim(Std.string(current));
                final number : Float = ((numericText.length == 0) ? 0 : Std.parseFloat(numericText));
                return inverted != GDInstructionOperands.compare(number, parameters[2], this.number(parameters[3]));
            case 8:
                if (this.arguments.containsKey(parameters[0])) {
                    return inverted != this.variables.has(this.arguments.get(parameters[0]), this.text(parameters[1]));
                }
                
            case 9:
                if (parameters[0].contains("[")) {
                    return inverted != (jre.lang.JavaNumber.promoted(jre.lang.JavaObject.equals(true, this.variables.get(this.scene, this.indexedPath(parameters[0]))) == this.truth(parameters[1])));
                }
                if (this.arguments.containsKey(parameters[0])) {
                    return inverted != (this.truth(Std.string(this.arguments.get(parameters[0]))) == this.truth(parameters[1]));
                }
                if (this.hasBehaviorField(parameters[0])) {
                    return inverted != (jre.lang.JavaNumber.promoted(jre.lang.JavaObject.equals(true, this.behaviorField(parameters[0])) == this.truth(parameters[1])));
                }
                
            case 10:
                if (this.arguments.containsKey(parameters[0]) || this.hasBehaviorField(parameters[0])) {
                    final source : Any = (this.arguments.containsKey(parameters[0]) ? this.arguments.get(parameters[0]) : this.behaviorField(parameters[0]));
                    return inverted != GDInstructionOperands.compare(jre.lang.JavaObject.compareTo(Std.string(source), this.text(parameters[2])), parameters[1], 0);
                }
                
            case 11:
                final argument : String = Std.string(this.arguments.getOrDefault(this.text(parameters[0]), ""));
                return inverted != GDInstructionOperands.compare(Reflect.compare(argument, this.text(parameters[2])), parameters[1], 0);
            case 12:
                return inverted != GDInstructionOperands.compare(this.target(parameters[0]).gdObject.opacity, parameters[1], this.number(parameters[2]));
            case 13:
                return inverted != (jre.lang.JavaNumber.promoted(jre.lang.JavaObject.equals(true, this.variables.get(this.scene, parameters[0])) == this.truth(parameters[1])));
            case 14:
                return inverted != this.state.sceneStarted;
            case 15:
                return inverted != this.state.held(this.text(parameters[1]));
            case 16:
                return inverted != this.state.justReleased(this.text(parameters[1]));
            case 17:
                return inverted != this.collides(parameters[0], parameters[1]);
            case 18:
                return inverted != (this.target(parameters[0]).gdObject.scaleY < 0);
            case 19:
                return inverted != (this.target(parameters[0]).gdObject.scaleX < 0);
            case 20:
                final dx : Float = this.number(parameters[0] + ".CenterX()") - this.number(parameters[1] + ".CenterX()");
                final dy : Float = this.number(parameters[0] + ".CenterY()") - this.number(parameters[1] + ".CenterY()");
                return inverted != (jre.lang.JavaNumber.promoted(jre.lang.JavaMath.hypot(dx, dy)
             <= this.number(parameters[2])));
            case 21:
                final flag : Any = this.variables.get(this.target(parameters[0]).gdObject, parameters[1]);
                return inverted != (jre.lang.JavaNumber.promoted(jre.lang.JavaObject.equals(true, flag) == this.truth(parameters[2])));
            case 22:
                final position : Float = this.number(parameters[0] + "." + type.substring(3) + "()");
                return inverted != GDInstructionOperands.compare(position, parameters[1], this.number(parameters[2]));
            case 23:
                return inverted != GDInstructionOperands.compare(GDInstructionOperands.property(this.target(parameters[0]).gdObject, type), parameters[1], this.number(parameters[2]));
            case 24:
                return inverted != GDInstructionOperands.compare(this.layers(parameters[0]).size(), parameters[1], this.number(parameters[2]));
            case 25:
                return inverted != this.scene.instructions.platforms.moving(this.target(parameters[0]));
            case 26:
                return inverted != this.state.platforms.canJump(this.target(parameters[0]));
            case 27:
                return inverted != this.state.platforms.jumping(this.target(parameters[0]));
            case 28:
                return inverted != this.truth(Std.string(this.arguments.get(GDInstructionOperands.unquote(parameters[0]))));
            default:
                
        } }
        if ((type == "LayerVisible")) {
            final layer : GDGameLayer = this.target("Object");
            return inverted != (layer.isVisible() && jre.lang.JavaObject.equals(layer.gdObject.gdLayerName, this.text(parameters[1])));
        }
        if ((type == "Visible")) {
            return inverted != this.target(parameters[0]).isVisible();
        }
        if ((type == "SourisX") || (type == "SourisY")) {
            final layer : String = this.text(parameters[3]);
            final coordinate : Float = ((type == "SourisX") ? this.util.MouseX() + this.state.cameraLeft(layer) : this.util.MouseY() + this.state.cameraTop(layer));
            return inverted != GDInstructionOperands.compare(coordinate, parameters[1], this.number(parameters[2]));
        }
        if ((type == "SourisBouton")) {
            return inverted != this.state.touchStarted;
        }
        if ((type == "Egal")) {
            return inverted != GDInstructionOperands.compare(this.number(parameters[0]), parameters[1], this.number(parameters[2]));
        }
        final property : Int = type.lastIndexOf("::Property");
        if (property > 0) {
            final name : String = this.propertyPath(Std.string(this.arguments.get(parameters[1])), type.substring(property + 10));
            final value : Any = this.variables.get(this.target(parameters[0]).gdObject, name);
            if (parameters.length == 2) {
                return inverted != jre.lang.JavaObject.equals(true, value);
            }
            if (Std.isOfType(value, String)) {
                return inverted != GDInstructionOperands.compare(Reflect.compare(((cast value : String)), this.text(parameters[3])), parameters[2], 0);
            }
            return inverted != GDInstructionOperands.compare(jre.lang.JavaObject.doubleValue(((cast value : Dynamic))), parameters[2], this.number(parameters[3]));
        }
        if (StringTools.startsWith(type, this.extension + "::")) {
            return inverted != jre.lang.JavaObject.equals(true, this.dispatch(type, parameters));
        }
        if (("VarScene" == type)) {
            if (jre.lang.JavaString.endsWith(parameters[0], "]")) {
                return inverted != GDInstructionOperands.compare(this.number(parameters[0]), parameters[1], this.number(parameters[2]));
            }
            final path : String = this.indexedPath(parameters[0]);
            final left : Any = (this.variables.has(this.scene, path) ? this.variables.get(this.scene, path) : 0);
            return inverted != GDInstructionOperands.compare(jre.lang.JavaObject.doubleValue(((cast left : Dynamic))), parameters[1], this.number(parameters[2]));
        }
        if (("Angle" == type)) {
            final layer : GDGameLayer = (cast this.arguments.get(parameters[0]) : GDGameLayer);
            return inverted != GDInstructionOperands.compare(layer.gdObject.Angle(), parameters[1], this.number(parameters[2]));
        }
        final instruction : GDInstruction = new GDInstruction(this.scene, this.game, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]), type, inverted, parameters);
        instruction.arguments.putAll(this.arguments);
        return instruction.execute();
    }

    private function truth(value : String) : Bool {
        return ("true".toLowerCase() == value.toLowerCase()) || ("yes".toLowerCase() == value.toLowerCase()) || ("1" == value);
    }

    private function overlap(a : GDGameLayer, b : GDGameLayer) : Bool {
        return a != b && a.gdObject.X() < b.gdObject.X2() && a.gdObject.X2() > b.gdObject.X() && a.gdObject.Y() < b.gdObject.Y2() && a.gdObject.Y2() > b.gdObject.Y();
    }

    private function collides(first : String, second : String) : Bool {
        if (!this.arguments.containsKey(first)) {
            return false;
        }
        final a : GDGameLayer = this.target(first);
        for (jforeachN87035 in jre.lang.JavaIterable.of(this.layers(second))) {
            var b : GDGameLayer = jforeachN87035;
            if (this.overlap(a, b)) {
                return true;
            }
        }
        return false;
    }

    private function separate(a : GDGameLayer, b : GDGameLayer) : Void {
        if (!this.overlap(a, b)) {
            return;
        }
        final left : Int = jre.lang.JavaNumber.toInt(b.gdObject.X() - a.gdObject.X2());
        final right : Int = jre.lang.JavaNumber.toInt(b.gdObject.X2() - a.gdObject.X());
        final top : Int = jre.lang.JavaNumber.toInt(b.gdObject.Y() - a.gdObject.Y2());
        final bottom : Int = jre.lang.JavaNumber.toInt(b.gdObject.Y2() - a.gdObject.Y());
        final dx : Int = (jre.lang.JavaMath.iabs(left) < jre.lang.JavaMath.iabs(right) ? left : right);
        final dy : Int = (jre.lang.JavaMath.iabs(top) < jre.lang.JavaMath.iabs(bottom) ? top : bottom);
        final horizontal : Bool = jre.lang.JavaMath.iabs(dx) < jre.lang.JavaMath.iabs(dy);
        a.setPosition(a.gdObject.X() + ((horizontal ? dx : 0)), a.gdObject.Y() + ((horizontal ? 0 : dy)), a.getZP());
        a.updateGDObject(0);
    }

    private function target(name : String) : GDGameLayer {
        final value : Any = this.arguments.get(name);
        if (!(Std.isOfType(value, GDGameLayer))) {
            throw new IllegalArgumentException("Missing object " + name);
        }
        return (cast value : GDGameLayer);
    }

    private function propertyPath(behavior : String, property : String) : String {
        return "__behavior." + behavior + "." + property;
    }

    public var extension : String;
    public var behaviorType : String;
    private var opacity : Int;
    private var outlineOpacity : Int;
    private var outlineWidth : Int = 0;
    private var fillColor : String;
    private var outlineColor : String;
    // throws Exception
    public function defaultValue(key : String, type : String, value : String) : Void {
        final path : String = this.propertyPath(Std.string(this.arguments.get("Behavior")), key);
        final owner : GDGameLayer = this.target("Object");
        if (!this.variables.has(owner.gdObject, path)) {
            var initial : Any = null;
            if ((type == "Number")) {
                initial = ((value.length == 0) ? 0.0 : Std.parseFloat(StringTools.replace(value, String.fromCharCode(",".code), String.fromCharCode(".".code))
            ));
            } else if ((type == "Boolean")) {
                initial = jre.lang.Boolean.valueOf(value);
            } else {
                initial = value;
            }
            this.variables.set(owner.gdObject, path, initial);
        }
    }

    private function fieldPath(key : String) : String {
        return this.propertyPath(Std.string(this.arguments.get("Behavior")), key);
    }

    // throws Exception
    private function hasBehaviorField(key : String) : Bool {
        return this.arguments.containsKey("Behavior") && Std.isOfType(this.arguments.get("Object"), GDGameLayer) && this.variables.has(this.target("Object").gdObject, this.fieldPath(key));
    }

    // throws Exception
    private function behaviorField(key : String) : Any {
        return this.variables.get(this.target("Object").gdObject, this.fieldPath(key));
    }

    // throws Exception
    public override function text(value : String) : String {
        final expression : String = StringTools.trim(value);
        if (!this.arguments.containsKey(expression) && this.hasBehaviorField(expression)) {
            final field : Any = this.behaviorField(expression);
            if (Std.isOfType(field, String)) {
                return (cast field : String);
            }
        }
        final dot : Int = expression.indexOf(String.fromCharCode(".".code));
        final separator : Int = expression.indexOf("::");
        if (dot > 0 && separator > dot && StringTools.endsWith(expression, "()") && jre.lang.JavaNumber.promoted(expression.indexOf(String.fromCharCode("(".code)) == jre.lang.JavaNumber.toInt(expression.length - 2)) && Std.isOfType(this.arguments.get(expression.substring(0, dot)), GDGameLayer) && expression.indexOf(String.fromCharCode(" ".code)) < 0 && expression.indexOf(String.fromCharCode("+".code)) < 0) {
            return Std.string(this.property(StringTools.replace(expression, "::this.gdUtil.", "::")));
        }
        return super.text(value);
    }

    // throws Exception
    private function property(expression : String) : Any {
        final dot : Int = expression.indexOf(String.fromCharCode(".".code));
        final marker : Int = expression.indexOf("::");
        final name : String = expression.substring(dot + 1, marker);
        final behavior : String = Std.string(this.arguments.getOrDefault(name, name));
        final owner : GDGameLayer = this.target(expression.substring(0, dot));
        final member : String = expression.substring(marker + 2, expression.length - 2);
        if (("PlayingCard" == behavior) || (("Behavior" == name) && ("PlayingCard" == this.behaviorType))) {
            if (("Value" == member) || ("SuiteId" == member) || ("Id" == member)) {
                return GDInstructionOperands.cardNumber(this.cardId(owner, behavior), member);
            }
        }
        if ((member == "MaxSpeed")) {
            return this.state.platforms.maximumSpeed(owner);
        }
        if (StringTools.startsWith(member, "Property")) {
            return this.variables.get(owner.gdObject, this.propertyPath(behavior, member.substring(8)));
        }
        final type : String = (("Behavior" == name) && !(this.behaviorType.length == 0) ? this.behaviorType : behavior);
        final node : GDNode = this.game.extensionNode(this.extension + "__" + type + "__" + member + "GDNode", this.registry);
        node.processExtensionParams(haxe.ds.Vector.fromArrayCopy(([this, owner, behavior] : Array<Any>)), haxe.ds.Vector.fromArrayCopy([for (index in 0...3) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...3) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...3) 0.0]));
        return node.getReturnValue();
    }

    // throws Exception
    public override function number(source : String) : Float {
        final expression : String = StringTools.replace(StringTools.replace(StringTools.trim(source), "::this.gdUtil.", "::"), "this.gdUtil.", "");
        if (StringTools.startsWith(expression, "PlayingCard::")) {
            return jre.lang.JavaNumber.toFloat(super.number(expression));
        }
        if (this.hasBehaviorField(expression) && jre.lang.JavaObject.isNumber(this.behaviorField(expression))) {
            return jre.lang.JavaNumber.toFloat(jre.lang.JavaObject.doubleValue(((cast this.behaviorField(expression) : Dynamic))));
        }
        if (StringTools.startsWith(expression, "Inventories[")) {
            return jre.lang.JavaNumber.toFloat(super.number(this.structurePath(expression)));
        }
        if (StringTools.startsWith(expression, "round(") && StringTools.endsWith(expression, ")")) {
            return jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.roundD(this.number(expression.substring(6, expression.length - 1))));
        }
        if (StringTools.startsWith(expression, "RandomFloatInRange(") && StringTools.endsWith(expression, ")")) {
            final args : String = expression.substring(19, expression.length - 1);
            final split : Int = GDInstructionOperands.operator_(args, ",");
            return jre.lang.JavaNumber.toFloat(this.util.RandomFloatInRange(this.number(args.substring(0, split)), this.number(args.substring(split + 1))));
        }
        if (StringTools.startsWith(expression, "max(") && StringTools.endsWith(expression, ")")) {
            final args : String = expression.substring(4, expression.length - 1);
            final split : Int = GDInstructionOperands.operator_(args, ",");
            return jre.lang.JavaMath.dmax(this.number(args.substring(0, split)), this.number(args.substring(split + 1)));
        }
        final dot : Int = expression.indexOf(String.fromCharCode(".".code));
        if (dot > 0 && expression.indexOf("::") > dot && Std.isOfType(this.arguments.get(expression.substring(0, dot)), GDGameLayer) && StringTools.endsWith(expression, "()") && jre.lang.JavaNumber.promoted(expression.indexOf(String.fromCharCode("(".code)) == jre.lang.JavaNumber.toInt(expression.length - 2)) && expression.indexOf(String.fromCharCode("*".code)) < 0 && expression.indexOf(String.fromCharCode("/".code)) < 0 && expression.indexOf(String.fromCharCode("+".code)) < 0 && expression.indexOf(String.fromCharCode("-".code)) < 0) {
            return jre.lang.JavaNumber.toFloat(jre.lang.JavaObject.doubleValue(((cast this.property(expression) : Dynamic))));
        }
        return jre.lang.JavaNumber.toFloat(super.number(expression));
    }

    private function paintColor(drawing : GDPrimitiveDrawing, color : String, alpha : Int) : Void {
        final first : Int = color.indexOf(String.fromCharCode(";".code));
        final last : Int = color.lastIndexOf(String.fromCharCode(";".code));
        final rgb : Int = jre.lang.JavaNumber.promoted(jre.lang.Integer.parseInt(color.substring(0, first)) * 65536) + jre.lang.JavaNumber.promoted(jre.lang.Integer.parseInt(color.substring(first + 1, last)) * 256) + jre.lang.Integer.parseInt(color.substring(last + 1));
        drawing.addFillColor(BasicColorFactory.getInstance().createInstanceA(alpha << 24, rgb));
    }

    // throws Exception
    private function draw(kind : String, args : haxe.ds.Vector<String>) : Void {
        final drawing : GDPrimitiveDrawing = (cast this.target(args[0]).primitiveDrawing : GDPrimitiveDrawing);
        switch (kind) {
            case switchValue if (switchValue == "FillOpacity"):
                this.opacity = jre.lang.JavaMath.d2i(this.number(args[2]));
                return;
            case switchValue if (switchValue == "OutlineOpacity"):
                this.outlineOpacity = jre.lang.JavaMath.d2i(this.number(args[2]));
                return;
            case switchValue if (switchValue == "OutlineSize"):
                this.outlineWidth = jre.lang.JavaMath.d2i(this.number(args[2]));
                return;
            case switchValue if (switchValue == "FillColor"):
                this.fillColor = this.color(args[1]);
                return;
            case switchValue if (switchValue == "OutlineColor"):
                this.outlineColor = this.color(args[1]);
                return;
            case switchValue if (switchValue == "Rectangle"):
                final x : Int = jre.lang.JavaMath.d2i(this.number(args[1]));
                final y : Int = jre.lang.JavaMath.d2i(this.number(args[2]));
                final right : Int = jre.lang.JavaMath.d2i(this.number(args[3]));
                final bottom : Int = jre.lang.JavaMath.d2i(this.number(args[4]));
                final border : Int = this.outlineWidth;
                if (border > 0) {
                    this.paintColor(drawing, this.outlineColor, this.outlineOpacity);
                    drawing.addFillRectangle(x, y, right, bottom);
                }
                this.paintColor(drawing, this.fillColor, this.opacity);
                drawing.addFillRectangle(x + border, y + border, right - border, bottom - border);
                return;
            case switchValue if (switchValue == "Circle"):
                final cx : Int = jre.lang.JavaMath.d2i(this.number(args[1]));
                final cy : Int = jre.lang.JavaMath.d2i(this.number(args[2]));
                final radius : Int = jre.lang.JavaMath.d2i(this.number(args[3]));
                this.paintColor(drawing, this.fillColor, this.opacity);
                for (row in -radius...radius + 1) {
                    final chord : Int = jre.lang.JavaMath.d2i(Math.sqrt(radius * radius - row * row));
                    drawing.addFillRectangle(cx - chord, cy + row, cx + chord + 1, cy + row + 1);
                }
                return;
            default:
                throw new UnsupportedOperationException("Primitive drawing " + kind);
        }
    }

    // throws Exception
    private function color(arg : String) : String {
        return (StringTools.contains(arg, "::") ? Std.string(this.property(StringTools.replace(arg, "::this.gdUtil.", "::"))) : this.text(arg));
    }

    // throws Exception
    public function action(type : String, inverted : Bool, parameters : haxe.ds.Vector<String>) : Void {
        if (this.receiverDeleted) {
            return;
        }
        { final jswitch_N96255 = type; var jcase_N96255 : Int = 1000000;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "PlayingCard::PlayingCard::SetCardId")) jcase_N96255 = 0;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "Tween::TweenBehavior::AddObjectWidthTween2" || jswitch_N96255 == "Tween::TweenBehavior::AddObjectHeightTween2")) jcase_N96255 = 1;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "TextObject::ChangeColor")) jcase_N96255 = 2;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "TextObject::ShowShadow")) jcase_N96255 = 3;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "TextObject::SetOutline")) jcase_N96255 = 4;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "TextObject::SetShadow")) jcase_N96255 = 5;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "TextObject::Text::SetFontSize")) jcase_N96255 = 6;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "TextObject::String")) jcase_N96255 = 7;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "TiledSpriteObject::Opacity" || jswitch_N96255 == "SetX" || jswitch_N96255 == "SetY")) jcase_N96255 = 8;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "RotateTowardAngle")) jcase_N96255 = 9;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "SetAngle")) jcase_N96255 = 10;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "AddForceTowardPosition" || jswitch_N96255 == "RotateTowardPosition")) jcase_N96255 = 11;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "AddForceAL")) jcase_N96255 = 12;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "ClearForces" || jswitch_N96255 == "Arreter")) jcase_N96255 = 13;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "SetNumberVariable")) jcase_N96255 = 14;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "SetBooleanVariable")) jcase_N96255 = 15;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "SetStringVariable")) jcase_N96255 = 16;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "PlaySound")) jcase_N96255 = 17;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "SceneVariablePushNumber" || jswitch_N96255 == "SceneVariableRemoveAt" || jswitch_N96255 == "GlobalVariableRemoveAt" || jswitch_N96255 == "GlobalVariablePushString" || jswitch_N96255 == "PushStringToObjectVariable" || jswitch_N96255 == "CopyVariableToArgument" || jswitch_N96255 == "CopyVariableToArgument2" || jswitch_N96255 == "CopyArgumentToVariable" || jswitch_N96255 == "CopyArgumentToVariable2" || jswitch_N96255 == "SetZOrder" || jswitch_N96255 == "VariableRemoveChild")) jcase_N96255 = 18;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "ResetTimer")) jcase_N96255 = 19;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "RemoveTimer")) jcase_N96255 = 20;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "ModVarGlobal")) jcase_N96255 = 21;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "ModVarGlobalTxt")) jcase_N96255 = 22;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "SetGlobalVariableAsBoolean")) jcase_N96255 = 23;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "ResetObjectTimer")) jcase_N96255 = 24;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "RemoveObjectTimer")) jcase_N96255 = 25;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "SetReturnBoolean")) jcase_N96255 = 26;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "SetReturnString")) jcase_N96255 = 27;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "EnableEffect" || jswitch_N96255 == "SetEffectStringParameter")) jcase_N96255 = 28;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "SetSceneVariableAsBoolean")) jcase_N96255 = 29;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "Create")) jcase_N96255 = 30;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "ChangeWidth" || jswitch_N96255 == "ChangeHeight")) jcase_N96255 = 31;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "Delete")) jcase_N96255 = 32;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "TopDownMovementBehavior::SimulateLeftKey" || jswitch_N96255 == "TopDownMovementBehavior::SimulateRightKey" || jswitch_N96255 == "TopDownMovementBehavior::SimulateUpKey" || jswitch_N96255 == "TopDownMovementBehavior::SimulateDownKey")) jcase_N96255 = 33;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "PlatformBehavior::SimulateRightKey" || jswitch_N96255 == "PlatformBehavior::SimulateLeftKey")) jcase_N96255 = 34;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "PlatformBehavior::MaxSpeed")) jcase_N96255 = 35;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "PlatformBehavior::IgnoreDefaultControls")) jcase_N96255 = 36;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "PlatformBehavior::ChangePlatformType")) jcase_N96255 = 37;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "SetBooleanObjectVariable" || jswitch_N96255 == "SetObjectVariableAsBoolean")) jcase_N96255 = 38;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "SeparateFromObjects")) jcase_N96255 = 39;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "SetStringObjectVariable")) jcase_N96255 = 40;
            if (jcase_N96255 == 1000000 && (jswitch_N96255 == "SetNumberObjectVariable" || jswitch_N96255 == "ModVarObjet")) jcase_N96255 = 41;
            if (jcase_N96255 == 1000000) jcase_N96255 = 42;
            do {
                if (jcase_N96255 <= 0) {
                this.setCardId(this.target(parameters[0]), Std.string(this.arguments.getOrDefault(parameters[1], parameters[1])), this.number(parameters[2]));
                return;
                }
                if (jcase_N96255 <= 1) {
                this.state.tweens.startSize(this.target(parameters[0]), this.text(parameters[2]), StringTools.endsWith(type, "WidthTween2"), this.number(parameters[3]), this.text(parameters[4]), this.state.sceneTime(), jre.lang.JavaMath.d2l((1000.0 * this.number(parameters[5]))), this.truth(parameters[6]));
                return;
                }
                if (jcase_N96255 <= 2) {
                jre.lang.JavaField.op(this.target(parameters[0]).textStyle().colorField = GDRichText.rgb(this.text(parameters[1])));
                return;
                }
                if (jcase_N96255 <= 3) {
                this.target(parameters[0]).textStyle().shadow = ("yes" == parameters[1]) || (parameters[1].toLowerCase() == "true");
                return;
                }
                if (jcase_N96255 <= 4) {
                final outline : GDRichText = this.target(parameters[0]).textStyle();
                outline.outline = GDRichText.rgb(this.text(parameters[1]));
                outline.outlineWidth = jre.lang.JavaMath.d2i(this.number(parameters[2]));
                return;
                }
                if (jcase_N96255 <= 5) {
                final shadow : GDRichText = this.target(parameters[0]).textStyle();
                shadow.shadowColor = GDRichText.rgb(this.text(parameters[1]));
                shadow.distance = jre.lang.JavaMath.d2i(this.number(parameters[3]));
                shadow.direction = this.number(parameters[4]);
                return;
                }
                if (jcase_N96255 <= 6) {
                this.target(parameters[0]).textStyle().size = jre.lang.JavaMath.imax(1, jre.lang.JavaMath.d2i(this.number(parameters[2])));
                return;
                }
                if (jcase_N96255 <= 7) {
                final label : GDGameLayer = this.target(parameters[0]);
                final content : String = this.text(parameters[2]);
                label.setText((("+" == parameters[1]) ? label.Text() + content : content));
                return;
                }
                if (jcase_N96255 <= 8) {
                final eventAction : String = ((type == "SetX") ? "MettreX" : ((type == "SetY") ? "MettreY" : ((type == "TiledSpriteObject::Opacity") ? "Opacity" : type)));
                final actionArgs : haxe.ds.Vector<String> = Arrays.copyOf(parameters, parameters.length);
                if ((type == "SetX") || (type == "SetY")) {
                    actionArgs[2] = Std.string(this.number(parameters[2]));
                }
                final action : GDInstruction = new GDInstruction(this.scene, this.game, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]), eventAction, false, actionArgs);
                action.arguments.putAll(this.arguments);
                action.execute();
                return;
                }
                if (jcase_N96255 <= 9) {
                final turning : GDGameLayer = this.target(parameters[0]);
                final difference : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.IEEEremainder(cast (this.number(parameters[1])- jre.lang.JavaNumber.toFloat(turning.gdObject.Angle())), 360.0)
            );
                final speedLimit : Float = jre.lang.JavaMath.dabs(this.number(parameters[2]));
                final maxTurn : Float = (speedLimit == 0.0 ? 180 : jre.lang.JavaNumber.promoted(speedLimit* jre.lang.JavaNumber.toFloat(this.util.TimeDelta())));
                this.state.eventForces.rotate(turning, jre.lang.JavaMath.dmax(-maxTurn, jre.lang.JavaMath.dmin(maxTurn, difference)));
                return;
                }
                if (jcase_N96255 <= 10) {
                final rotated : GDGameLayer = this.target(parameters[0]);
                rotated.gdObject.setAngle(((((jre.lang.JavaMath.roundD(this.number(parameters[2]))).low) << 16) >> 16), rotated);
                return;
                }
                if (jcase_N96255 <= 11) {
                final aimed : GDGameLayer = this.target(parameters[0]);
                final dx : Float = this.number(parameters[1])- jre.lang.JavaNumber.toFloat(aimed.gdObject.CenterX());
                final dy : Float = this.number(parameters[2])- jre.lang.JavaNumber.toFloat(aimed.gdObject.CenterY());
                if (dx == 0.0 && dy == 0.0) {
                    return;
                }
                final direction : Float = ((Math.atan2(jre.lang.JavaNumber.toFloat(dy), jre.lang.JavaNumber.toFloat(dx))) * 180 / Math.PI);
                if (("AddForceTowardPosition" == type)) {
                    this.state.eventForces.add(aimed, direction, this.number(parameters[3]));
                } else {
                    final current : Float = jre.lang.JavaNumber.toFloat(aimed.gdObject.Angle());
                    final speed : Float = jre.lang.JavaMath.dabs(this.number(parameters[3]));
                    final limit : Float = (speed == 0.0 ? 180 : jre.lang.JavaNumber.promoted(speed* jre.lang.JavaNumber.toFloat(this.util.TimeDelta())));
                    final turn : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.IEEEremainder(direction - current, 360)
            );
                    aimed.gdObject.setAngle(((((jre.lang.JavaMath.roundD(current + jre.lang.JavaMath.dmax(-limit, jre.lang.JavaMath.dmin(limit, turn)))).low) << 16) >> 16), aimed);
                }
                return;
                }
                if (jcase_N96255 <= 12) {
                this.state.eventForces.add(this.target(parameters[0]), this.number(parameters[1]), this.number(parameters[2]));
                return;
                }
                if (jcase_N96255 <= 13) {
                this.state.eventForces.stop(this.target(parameters[0]));
                return;
                }
                if (jcase_N96255 <= 14) {
                if (this.hasBehaviorField(parameters[0])) {
                    this.assign(this.target("Object").gdObject, this.fieldPath(parameters[0]), parameters[1], parameters[2]);
                    return;
                }
                this.assign(parameters[0], parameters[1], parameters[2]);
                return;
                }
                if (jcase_N96255 <= 15) {
                if (this.hasBehaviorField(parameters[0])) {
                    this.variables.set(this.target("Object").gdObject, this.fieldPath(parameters[0]), this.truth(parameters[1]));
                    return;
                }
                break;
                }
                if (jcase_N96255 <= 16) {
                if (!this.hasBehaviorField(parameters[0]) && ("=" == parameters[1])) {
                    this.variables.set(this.scene, this.indexedPath(parameters[0]), this.text(parameters[2]));
                    return;
                }
                if (this.hasBehaviorField(parameters[0])) {
                    final prefix : String = (("+" == parameters[1]) ? Std.string(this.behaviorField(parameters[0])) : "");
                    this.variables.set(this.target("Object").gdObject, this.fieldPath(parameters[0]), prefix + this.text(parameters[2]));
                    return;
                }
                break;
                }
                if (jcase_N96255 <= 17) {
                this.game.playExtensionSound(parameters[1]);
                return;
                }
                if (jcase_N96255 <= 18) {
                final operation : String = (("CopyArgumentToVariable" == type) ? "CopyArgumentToVariable2" : type);
                final copyOut : Bool = (type == "CopyVariableToArgument") || (type == "CopyVariableToArgument2");
                final operands : haxe.ds.Vector<String> = (copyOut ? haxe.ds.Vector.fromArrayCopy(([parameters[0], this.indexedPath(parameters[1])] : Array<String>)) : parameters);
                final instruction : GDInstruction = new GDInstruction(this.scene, this.game, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]), operation, false, operands);
                instruction.arguments.putAll(this.arguments);
                instruction.execute();
                return;
                }
                if (jcase_N96255 <= 19) {
                this.state.resetTimer(this.text(parameters[1]));
                return;
                }
                if (jcase_N96255 <= 20) {
                this.state.removeTimer(this.text(parameters[1]));
                return;
                }
                if (jcase_N96255 <= 21) {
                this.assign(this.game, this.indexedPath(parameters[0]), parameters[1], parameters[2]);
                return;
                }
                if (jcase_N96255 <= 22) {
                {
                    final path : String = this.indexedPath(parameters[0]);
                    final before : String = (("+" == parameters[1]) && this.variables.has(this.game, path) ? Std.string(this.variables.get(this.game, path)) : "");
                    this.variables.set(this.game, path, before + this.text(parameters[2]));
                    return;
                }
                }
                if (jcase_N96255 <= 23) {
                this.variables.set(this.game, this.indexedPath(parameters[0]), this.truth(parameters[1]));
                return;
                }
                if (jcase_N96255 <= 24) {
                this.state.resetObjectTimer(this.target(parameters[0]), this.text(parameters[1]));
                return;
                }
                if (jcase_N96255 <= 25) {
                this.state.removeObjectTimer(this.target(parameters[0]), this.text(parameters[1]));
                return;
                }
                if (jcase_N96255 <= 26) {
                this.returned = this.truth(parameters[0]);
                this.hasReturn = true;
                return;
                }
                if (jcase_N96255 <= 27) {
                this.returned = this.text(parameters[0]);
                this.hasReturn = true;
                return;
                }
                if (jcase_N96255 <= 28) {
                final effect : GDInstruction = new GDInstruction(this.scene, this.game, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]), type, false, parameters);
                effect.arguments.putAll(this.arguments);
                effect.execute();
                return;
                }
                if (jcase_N96255 <= 29) {
                this.variables.set(this.scene, this.indexedPath(parameters[0]), this.truth(parameters[1]));
                return;
                }
                if (jcase_N96255 <= 30) {
                final name : String = parameters[1];
                if (!this.factories.containsKey(name)) {
                    throw new IllegalArgumentException("No creation binding for " + name);
                }
                final created : GDGameLayer = this.factories.get(name).create(this.state, jre.lang.JavaMath.d2i(this.number(parameters[2])), jre.lang.JavaMath.d2i(this.number(parameters[3])), this.text(parameters[4]));
                this.layers(name).add(created);
                this.select(name, created);
                return;
                }
                if (jcase_N96255 <= 31) {
                final target : GDGameLayer = this.target(parameters[0]);
                final size : Int = jre.lang.JavaMath.d2i(this.number(parameters[2]));
                if (!("=" == parameters[1])) {
                    throw new UnsupportedOperationException(type + " " + parameters[1]);
                }
                target.gdObject.updateSize(((type == "ChangeWidth") ? size : target.gdObject.width), ((type == "ChangeHeight") ? size : target.gdObject.height));
                target.updateSize();
                return;
                }
                if (jcase_N96255 <= 32) {
                for (jforeachN104224 in jre.lang.JavaIterable.of(this.layers(parameters[0]))) {
                    var anyType : GDGameLayer = jforeachN104224;
                    if (!anyType.isDestroyed()) {
                        anyType.setDestroyed(true);
                    }
                }
                this.layers(parameters[0]).clear();
                if (("Object" == parameters[0]) && this.arguments.containsKey("Behavior")) {
                    this.receiverDeleted = true;
                }
                this.arguments.remove(parameters[0]);
                return;
                }
                if (jcase_N96255 <= 33) {
                this.state.topDown.control(this.target(parameters[0]), type.substring(type.indexOf("::Simulate") + 10, type.length - 3));
                return;
                }
                if (jcase_N96255 <= 34) {
                this.state.platforms.control(this.target(parameters[0]), (StringTools.endsWith(type, "RightKey") ? "Right" : "Left"));
                return;
                }
                if (jcase_N96255 <= 35) {
                this.state.platforms.setMaximumSpeed(this.target(parameters[0]), this.number(parameters[3]));
                return;
                }
                if (jcase_N96255 <= 36) {
                this.state.platforms.ignoreControls(this.target(parameters[0]), this.truth(parameters[2]));
                return;
                }
                if (jcase_N96255 <= 37) {
                this.state.platforms.jumpThrough(this.target(parameters[0]), ("Jumpthru" == this.text(parameters[2])));
                return;
                }
                if (jcase_N96255 <= 38) {
                this.variables.set(this.target(parameters[0]).gdObject, parameters[1], this.truth(parameters[2]));
                return;
                }
                if (jcase_N96255 <= 39) {
                for (jforeachN105379 in jre.lang.JavaIterable.of(this.layers(parameters[1]))) {
                    var other : GDGameLayer = jforeachN105379;
                    this.separate(this.target(parameters[0]), other);
                }
                return;
                }
                if (jcase_N96255 <= 40) {
                final ownerLayer : GDGameLayer = this.target(parameters[0]);
                final fieldName : String = this.indexedPath(parameters[1]);
                final prefix : String = (("+" == parameters[2]) && this.variables.has(ownerLayer.gdObject, fieldName) ? Std.string(this.variables.get(ownerLayer.gdObject, fieldName)) : "");
                this.variables.set(ownerLayer.gdObject, fieldName, prefix + this.text(parameters[3]));
                return;
                }
                if (jcase_N96255 <= 41) {
                this.assign(this.target(parameters[0]).gdObject, parameters[1], parameters[2], parameters[3]);
                return;
                }
                if (jcase_N96255 <= 42) {
                break;
                }
            } while (false);
        }
        if (StringTools.startsWith(type, "PrimitiveDrawing::")) {
            this.draw(type.substring("PrimitiveDrawing::".length), parameters);
            return;
        }
        if ((type == "Montre") || (type == "Cache") || (type == "Show") || (type == "Hide")) {
            this.target(parameters[0]).setVisible((type == "Montre") || (type == "Show"));
            return;
        }
        final separator : Int = type.lastIndexOf("::");
        if (separator > 0) {
            final member : String = type.substring(separator + 2);
            if (StringTools.startsWith(member, "SetProperty") && parameters.length == 3) {
                final behavior : String = Std.string(this.arguments.getOrDefault(parameters[1], parameters[1]));
                final path : String = this.propertyPath(behavior, member.substring("SetProperty".length));
                this.variables.set(this.target(parameters[0]).gdObject, path, this.truth(parameters[2]));
                return;
            }
            if (StringTools.startsWith(member, "SetProperty") && parameters.length == 4) {
                final behavior : String = Std.string(this.arguments.getOrDefault(parameters[1], parameters[1]));
                final path : String = this.propertyPath(behavior, member.substring("SetProperty".length));
                final owner : Any = this.target(parameters[0]).gdObject;
                if (Std.isOfType(this.variables.get(owner, path), String)) {
                    this.variables.set(owner, path, this.text(parameters[3]));
                } else {
                    this.assign(owner, path, parameters[2], parameters[3]);
                }
                return;
            }
            if (parameters.length >= 4 && jre.lang.JavaObject.equals(parameters[2], "=")) {
                final node : GDNode = this.game.extensionNode(StringTools.replace(type, "::", "__") + "GDNode", this.registry);
                final objects : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy(([this, this.target(parameters[0]), parameters[1], (this.number(parameters[3]))] : Array<Any>));
                node.processExtensionParams(objects, haxe.ds.Vector.fromArrayCopy([for (index in 0...4) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...4) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...4) 0.0]));
                return;
            }
        }
        if (StringTools.startsWith(type, this.extension + "::")) {
            this.dispatch(type, parameters);
            return;
        }
        throw new UnsupportedOperationException("Extension action " + type);
    }

    // throws Exception
    public function setResult(expression : String) : Void {
        this.result = this.number(expression);
    }

}

