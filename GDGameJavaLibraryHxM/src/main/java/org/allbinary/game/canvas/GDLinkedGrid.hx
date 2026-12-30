// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.IdentityHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.util.BasicArrayList;
using StringTools;
using jre.lang.JavaStringMethods;

// LinkTools searches expand from the targets through the caller's eligible objects. 
@:allow(org.allbinary.game.canvas) class GDLinkedGrid {
    public static final DISTANCE : String = "__linkTools.weightSum";
    public function new() {
    }

    private static function enqueue(open : ArrayList<GDLinkedGrid_Node>, node : GDLinkedGrid_Node) : Void {
        var left : Int = 0;
        var right : Int = open.size();
        while (left < right) {
            final middle : Int = Std.int((left + right) / 2);
            final current : GDLinkedGrid_Node = open.get(middle);
            if (current.cost < node.cost || (current.cost == node.cost && current.depth < node.depth)) {
                right = middle;
            } else {
                left = middle + 1;
            }
        }
        open.add(left, node);
    }

    // throws Exception
    public static function pathAction(data : GDInstruction, operation : String) : Bool {
        data.collect(data.p(0), data.selection);
        final terrain : ArrayList<GDGameLayer> = new ArrayList();
        final destinations : ArrayList<GDGameLayer> = new ArrayList();
        if ((operation == "MoveTo")) {
            data.collect(data.p(2), terrain);
            data.collect(data.p(3), destinations);
        }
        var result : Bool = false;
        {
            data.selected = 0;
            while (data.selected < data.selection.size()) {
                // continue skips the update below
            final actor : GDGameLayer = data.selection.get(data.selected);
            if (actor.isDestroyed()) {
                { jre.lang.JavaField.op(data.selected++); continue; }
            }
            if ((operation == "MoveTo")) {
                final motion : GDLinkedGrid_Motion = new GDLinkedGrid_Motion();
                if (motion.route(data, actor, terrain, destinations, data.text(data.p(4)))) {
                    data.state.linkMotion.put(actor, motion);
                    result = true;
                } else {
                    data.state.linkMotion.remove(actor);
                }
                { jre.lang.JavaField.op(data.selected++); continue; }
            }
            final motion : GDLinkedGrid_Motion = data.state.linkMotion.get(actor);
            if (motion == null) {
                { jre.lang.JavaField.op(data.selected++); continue; }
            }
            if ((operation == "ForgetPath")) {
                data.state.linkMotion.remove(actor);
                result = true;
            } else if ((operation == "HasReachedNode") && motion.atNode || (operation == "HasReachedDestination") && motion.arrived() || (operation == "IsMoving") && motion.moving()) {
                result = true;
            }
                jre.lang.JavaField.op(data.selected++);
            }
        }
        return result;
    }

    // throws Exception
    public static function reach(data : GDInstruction, node : Int, weighted : Bool) : Bool {
        final matches : GDInstanceSelection = data.state.picks(node);
        matches.reset();
        final candidates : ArrayList<GDGameLayer> = new ArrayList();
        data.collectScene(data.p(1), candidates);
        for (jforeachN72139 in jre.lang.JavaIterable.of(candidates)) {
            var layer : GDGameLayer = jforeachN72139;
            matches.consider(layer);
        }
        data.collect(data.p(1), candidates);
        final available : IdentityHashMap<GDGameLayer, Null<Bool>> = new IdentityHashMap();
        for (jforeachN72340 in jre.lang.JavaIterable.of(candidates)) {
            var layer : GDGameLayer = jforeachN72340;
            if (!layer.isDestroyed()) {
                available.put(layer, true);
            }
        }
        final targets : ArrayList<GDGameLayer> = new ArrayList();
        data.collect(data.p(2), targets);
        if (targets.isEmpty() || available.isEmpty()) {
            return false;
        }
        final initial : String = (weighted ? data.text(data.p(3)) : "");
        final limit : Float = jre.lang.JavaNumber.toFloat(data.n((weighted ? 4 : 3)));
        final costClass : String = data.text(data.p((weighted ? 5 : 4)));
        final maxDepth : Float = (weighted ? data.n(6) : Integer.MAX_VALUE);
        final skipFirst : Bool = weighted && (("yes".toLowerCase() == data.p(7).toLowerCase()) || ("true".toLowerCase() == data.p(7).toLowerCase()));
        final path : String = "linktools_Cost." + costClass;
        final open : ArrayList<GDLinkedGrid_Node> = new ArrayList();
        for (jforeachN73209 in jre.lang.JavaIterable.of(targets)) {
            var target : GDGameLayer = jforeachN73209;
            if (target.isDestroyed()) {
                continue;
            }
            final start : Float = ((initial.length == 0) ? 0 : data.numericVariable(target.gdObject, initial));
            data.variables.set(target.gdObject, GDLinkedGrid.DISTANCE, start);
            GDLinkedGrid.enqueue(open, new GDLinkedGrid_Node(target, start, 0));
        }
        var found : Bool = false;
        while (!open.isEmpty()) {
            final current : GDLinkedGrid_Node = open.remove(open.size() - 1);
            if (current.depth >= maxDepth) {
                continue;
            }
            final links : BasicArrayList = current.layer.linkedGDGameLayerList;
            for (i in 0...links.size()) {
                final next : GDGameLayer = (cast links.get(i) : GDGameLayer);
                if (!available.containsKey(next)) {
                    continue;
                }
                if (!(costClass.length == 0) && !data.variables.has(next.gdObject, path)) {
                    continue;
                }
                final terrain : Float = ((costClass.length == 0) ? 1 : data.numericVariable(next.gdObject, path));
                final cost : Float = (terrain == 0.0 || weighted ? terrain : 1);
                if (current.cost + cost > limit) {
                    continue;
                }
                final sum : Float = (skipFirst && current.depth == 0 ? current.cost : current.cost + cost);
                available.remove(next);
                matches.include(next);
                found = true;
                data.variables.set(next.gdObject, GDLinkedGrid.DISTANCE, sum);
                GDLinkedGrid.enqueue(open, new GDLinkedGrid_Node(next, sum, current.depth + 1));
            }
        }
        return found;
    }

    // throws Exception
    public static function snap(data : GDInstruction) : Bool {
        final width : Float = jre.lang.JavaNumber.toFloat(data.n(2));
        final height : Float = jre.lang.JavaNumber.toFloat(data.n(3));
        if (!(width > 0.0 && height > 0.0)) {
            return false;
        }
        final offsetX : Float = jre.lang.JavaNumber.toFloat(data.n(4));
        final offsetY : Float = jre.lang.JavaNumber.toFloat(data.n(5));
        data.collect(data.p(1), data.selection);
        for (jforeachN75105 in jre.lang.JavaIterable.of(data.selection)) {
            var layer : GDGameLayer = jforeachN75105;
            if (layer.isDestroyed()) {
                continue;
            }
            final x : Float = (jre.lang.JavaNumber.toFloat(layer.gdObject.X()) -offsetX) / width;
            final y : Float = (jre.lang.JavaNumber.toFloat(layer.gdObject.Y()) -offsetY) / height;
            var col : haxe.Int64 = jre.lang.JavaMath.roundD(2.0 * x);
            var row : haxe.Int64 = jre.lang.JavaMath.roundD(2.0 * y);
            if ((col + row) % 2 != 0) {
                final dx : Float = x - jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(col)) *0.5;
                final dy : Float = y - jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(row)) *0.5;
                if (jre.lang.JavaMath.dabs(dx) > jre.lang.JavaMath.dabs(dy)) {
                    col += haxe.Int64.ofInt((dx > 0.0 ? 1 : -1));
                } else {
                    row += haxe.Int64.ofInt((dy > 0.0 ? 1 : -1));
                }
            }
            layer.setPosition((jre.lang.JavaMath.roundD(offsetX + jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(col)) *0.5 * width)).low, (jre.lang.JavaMath.roundD(offsetY + jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(row)) *0.5 * height)).low, layer.getZP());
            layer.updateGDObject(0);
        }
        return true;
    }

    // throws Exception
    public static function linkIsometric(data : GDInstruction) : Bool {
        final width : Float = jre.lang.JavaNumber.toFloat(data.n(3));
        final height : Float = jre.lang.JavaNumber.toFloat(data.n(4));
        if (!(width > 0.0 && height > 0.0)) {
            return false;
        }
        final diagonal : Bool = ("yes".toLowerCase() == data.p(5).toLowerCase()) || ("true".toLowerCase() == data.p(5).toLowerCase());
        final neighbors : ArrayList<GDGameLayer> = new ArrayList();
        data.collect(data.p(1), data.selection);
        data.collect(data.p(2), neighbors);
        for (jforeachN76568 in jre.lang.JavaIterable.of(data.selection)) {
            var source : GDGameLayer = jforeachN76568;
            if (source.isDestroyed()) {
                continue;
            }
            for (jforeachN76606 in jre.lang.JavaIterable.of(neighbors)) {
                var neighbor : GDGameLayer = jforeachN76606;
                if (source == neighbor || neighbor.isDestroyed()) {
                    continue;
                }
                final x : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(source.gdObject.X() - neighbor.gdObject.X()));
                final y : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(source.gdObject.Y() - neighbor.gdObject.Y()));
                if (GDLinkedGrid.inCell(x - width * 0.5, y - height * 0.5, width, height) || (diagonal && (GDLinkedGrid.inCell(x - width, y, width, height) || GDLinkedGrid.inCell(x, y - height, width, height)))) {
                    GDInstruction.link(source, neighbor);
                }
            }
        }
        return true;
    }

    private static function inCell(x : Float, y : Float, width : Float, height : Float) : Bool {
        return jre.lang.JavaMath.dabs(x) / width + jre.lang.JavaMath.dabs(y) / height < 0.5;
    }

}

