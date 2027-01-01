// Generated Code Do Not Modify
package org.allbinary.game.canvas;

//import java.lang.reflect.Array;
import jre.util.ArrayList;
import jre.util.Arrays;
import jre.util.HashMap;
import jre.util.Map;
import jre.util.Map_Entry;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRichText;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.util.BasicArrayList;
using StringTools;
using jre.lang.JavaStringMethods;

// Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
@:allow(org.allbinary.game.canvas) class GDExtensionExpression extends GDNode {
    private final game : GDGlobals;
    private final registry : Any;
    private final names : haxe.ds.Vector<String>;
    private var result : Any;
    public function new(id : Int, game : GDGlobals, registry : Any, names : haxe.ds.Vector<String>) {
        super(id);
        this.result = 0;
        this.game = game;
        this.names = names;
        this.registry = registry;
    }

    public override function processExtensionParams(objects : haxe.ds.Vector<Any>, ints : haxe.ds.Vector<Int>, longs : haxe.ds.Vector<haxe.Int64>, floats : haxe.ds.Vector<Float>) : Bool {
        final frame : GDExtensionExpression_Frame = new GDExtensionExpression_Frame(GDSceneGlobals.current(), this.game, this.registry);
        if (objects != null && objects.length > 0 && Std.isOfType(objects[0], HashMap)) {
            for (jforeachN66419 in jre.lang.JavaIterable.of(((cast objects[0] : HashMap<Dynamic, Dynamic>)).entrySet())) {
                var entry : jre.util.Map.Entry<Dynamic, Dynamic> = jforeachN66419;
                if (Std.isOfType(entry.getValue(), GDGameLayer)) {
                    frame.bind(Std.string(entry.getKey()), entry.getValue());
                }
            }
        }
        for (i in 1...this.names.length) {
            if (objects != null && i < objects.length && objects[i] != null) {
                frame.bind(this.names[i], objects[i]);
            } else if (ints != null && i < ints.length) {
                frame.bind(this.names[i], ints[i]);
            }
        }
        try {
            if (objects != null && objects.length > 0 && jre.lang.JavaObject.isArray(objects[0])) {
                for (jforeachN67111 in jre.lang.JavaIterable.of((cast objects[0] : haxe.ds.Vector<haxe.ds.Vector<String>>))) {
                    var entry : haxe.ds.Vector<String> = jforeachN67111;
                    frame.defaultValue(entry[0], entry[1], entry[2]);
                }
            }
            this.evaluate(frame);
            this.result = (frame.hasReturn ? frame.returned : jre.lang.Double.valueOf(frame.result));
            return true;
        } catch (problem : haxe.Exception) {
            throw new IllegalStateException(problem);
        }
    }

    // throws Exception
    public function applyTo(caller : GDInstruction, layer : GDGameLayer, defaults : haxe.ds.Vector<haxe.ds.Vector<String>>) : Void {
        final args : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.names.length) null]);
        args[0] = defaults;
        args[1] = layer;
        args[2] = caller.p(1);
        for (i in 3...args.length) {
            final argument : String = caller.p(i - 1);
            if (this.numericParameter(i)) {
                args[i] = jre.lang.Double.valueOf(caller.n(i - 1));
            } else {
                args[i] = argument;
            }
        }
        this.processExtensionParams(args, haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) 0.0]));
    }

    // throws Exception
    public function processBehavior(scene : GDSceneGlobals, params : haxe.ds.Vector<String>, types : haxe.ds.Vector<String>, index : Int, picks : haxe.ds.Vector<GDGameLayer>, ...factories : GDExtensionObjectList) : Bool {
        final frame : GDExtensionExpression_Frame = new GDExtensionExpression_Frame(scene, this.game, this.registry);
        final layers : ArrayList<GDGameLayer> = new ArrayList();
        frame.context = picks;
        frame.collect(params[0], layers);
        for (i in 0...Std.int(layers.size())) {
            final layer : GDGameLayer = layers.get(i);
            if (index >= 0 && i != index) {
                continue;
            }
            if (picks.length > 0 && !GDExtensionExpression.contains(picks, layer) && GDExtensionExpression.hasSelection(picks, layers)) {
                continue;
            }
            final args : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.names.length) null]);
            args[1] = layer;
            {
                var p : Int = 1;
                while (p < types.length && p < params.length) {
                if ((("objectListOrEmptyIfJustDeclared" == types[p]) || ("objectList" == types[p])) && factories.length > 0) {
                    args[p + 1] = factories[0];
                } else if (("expression" == types[p])) {
                    args[p + 1] = jre.lang.Double.valueOf(frame.number(params[p]));
                } else {
                    args[p + 1] = frame.text(params[p]);
                }
                    p++;
                }
            }
            if (args.length == types.length + 2 && ("Value" == this.names[this.names.length - 1]) && params.length > types.length) {
                final valueIndex : Int = (("=" == params[types.length - 1]) ? types.length : types.length + 1);
                if (valueIndex < params.length) {
                    args[args.length - 1] = frame.number(params[valueIndex]);
                }
            }
            this.processExtensionParams(args, haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) 0.0]));
        }
        return true;
    }

    private static function contains(picks : haxe.ds.Vector<GDGameLayer>, layer : GDGameLayer) : Bool {
        for (jforeachN70263 in jre.lang.JavaIterable.of(picks)) {
            var picked : GDGameLayer = jforeachN70263;
            if (picked == layer) {
                return true;
            }
        }
        return false;
    }

    private static function hasSelection(picks : haxe.ds.Vector<GDGameLayer>, layers : ArrayList<GDGameLayer>) : Bool {
        for (jforeachN70446 in jre.lang.JavaIterable.of(picks)) {
            var picked : GDGameLayer = jforeachN70446;
            if (layers.contains(picked)) {
                return true;
            }
        }
        return false;
    }

    // throws Exception
    public function initializeBehavior(layers : BasicArrayList, behavior : String, defaults : haxe.ds.Vector<haxe.ds.Vector<String>>) : Void {
        final variables : GDInstructionVariables = GDSceneGlobals.current().instructions.variables;
        final initialized : String = "__behavior." + behavior + ".__initialized";
        for (i in 0...Std.int(layers.size())) {
            final layer : GDGameLayer = (cast layers.get(i) : GDGameLayer);
            if (variables.has(layer.gdObject, initialized)) {
                continue;
            }
            final parameters : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy(([defaults, layer, behavior] : Array<Any>));
            this.processExtensionParams(parameters, haxe.ds.Vector.fromArrayCopy([for (index in 0...3) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...3) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...3) 0.0]));
            variables.set(layer.gdObject, initialized, true);
        }
    }

    public function stepBehavior(layers : BasicArrayList, behavior : String, defaults : haxe.ds.Vector<haxe.ds.Vector<String>>) : Void {
        for (i in 0...Std.int(layers.size())) {
            final layer : GDGameLayer = (cast layers.get(i) : GDGameLayer);
            if (!GDSceneGlobals.current().instructions.enabled(layer, behavior)) {
                continue;
            }
            final parameters : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy(([defaults, layer, behavior] : Array<Any>));
            this.processExtensionParams(parameters, haxe.ds.Vector.fromArrayCopy([for (index in 0...3) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...3) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...3) 0.0]));
        }
    }

    public function operatorGetter() : String {
        return "";
    }

    public function numericParameter(position : Int) : Bool {
        return false;
    }

    // throws Exception
    public function evaluate(frame : GDExtensionExpression_Frame) : Void {
        throw new UnsupportedOperationException("Missing expression body");
    }

    public override function getReturnValue() : Any {
        return this.result;
    }

}

