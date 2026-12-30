// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.IdentityHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.util.BasicArrayList;
using StringTools;
using jre.lang.JavaStringMethods;

@:allow(org.allbinary.game.canvas) class GDLinkedGrid_Motion {
    private final path : ArrayList<haxe.ds.Vector<Int>> = new ArrayList();
    private var next : Int = 0;
    private var x : Float = 0.0;
    private var y : Float = 0.0;
    private var speed : Float = 0.0;
    public var atNode : Bool = false;
    public function moving() : Bool {
        return this.next < this.path.size();
    }

    public function arrived() : Bool {
        return this.atNode && !this.moving();
    }

    // throws Exception
    public function route(data : GDInstruction, actor : GDGameLayer, terrain : ArrayList<GDGameLayer>, destinations : ArrayList<GDGameLayer>, costClass : String) : Bool {
        this.path.clear();
        this.next = 0;
        this.atNode = false;
        this.speed = 0.0;
        this.x = jre.lang.JavaNumber.toFloat(actor.gdObject.X());
        this.y = jre.lang.JavaNumber.toFloat(actor.gdObject.Y());
        final toward : IdentityHashMap<GDGameLayer, GDGameLayer> = new IdentityHashMap();
        final available : IdentityHashMap<GDGameLayer, Null<Bool>> = new IdentityHashMap();
        for (jforeachN66299 in jre.lang.JavaIterable.of(terrain)) {
            var cell : GDGameLayer = jforeachN66299;
            if (!cell.isDestroyed()) {
                available.put(cell, true);
            }
        }
        final open : ArrayList<GDLinkedGrid_Node> = new ArrayList();
        for (jforeachN66486 in jre.lang.JavaIterable.of(destinations)) {
            var destination : GDGameLayer = jforeachN66486;
            if (!destination.isDestroyed()) {
                open.add(new GDLinkedGrid_Node(destination, 0, 0));
                available.remove(destination);
            }
        }
        final field : String = "linktools_Cost." + costClass;
        while (!open.isEmpty() && !toward.containsKey(actor)) {
            final current : GDLinkedGrid_Node = open.remove(open.size() - 1);
            final linked : BasicArrayList = current.layer.linkedGDGameLayerList;
            for (i in 0...linked.size()) {
                final adjacent : GDGameLayer = (cast linked.get(i) : GDGameLayer);
                if (adjacent == actor) {
                    toward.put(actor, current.layer);
                    break;
                }
                if (available.remove(adjacent) == null) {
                    continue;
                }
                if (!(costClass.length == 0) && !data.variables.has(adjacent.gdObject, field)) {
                    continue;
                }
                final weight : Float = ((costClass.length == 0) ? 1 : data.numericVariable(adjacent.gdObject, field));
                toward.put(adjacent, current.layer);
                GDLinkedGrid.enqueue(open, new GDLinkedGrid_Node(adjacent, current.cost + weight, current.depth + 1));
            }
        }
        var step : GDGameLayer = actor;
        while (toward.containsKey(step)) {
            final destination : GDGameLayer = toward.get(step);
            if (destination.gdObject.X() != step.gdObject.X() || destination.gdObject.Y() != step.gdObject.Y()) {
                this.path.add(haxe.ds.Vector.fromArrayCopy(([destination.gdObject.X(), destination.gdObject.Y()] : Array<Int>)));
            }
            step = destination;
        }
        return this.moving();
    }

    // throws Exception
    public function step(actor : GDGameLayer, millis : haxe.Int64, acceleration : Float, maximum : Float, rotate : Bool, rotationSpeed : Float, offset : Float) : Void {
        if (!this.moving()) {
            return;
        }
        final dt : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(millis)) /1000.0;
        this.speed = jre.lang.JavaMath.dmin(maximum, this.speed + acceleration * dt);
        final target : haxe.ds.Vector<Int> = this.path.get(this.next);
        final dx : Float = target[0] - this.x;
        final dy : Float = target[1] - this.y;
        final remaining : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(dx, dy)
            );
        final travel : Float = this.speed * dt;
        this.atNode = remaining <= travel;
        if (this.atNode) {
            this.x = target[0];
            this.y = target[1];
            this.next++;
            if (!this.moving()) {
                this.speed = 0.0;
            }
        } else {
            this.x += dx * travel / remaining;
            this.y += dy * travel / remaining;
        }
        if (rotate) {
            final heading : Float = ((Math.atan2(dy, dx)) * 180 / Math.PI) + offset;
            final angle : Float = jre.lang.JavaNumber.toFloat(actor.gdObject.Angle());
            final turn : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.IEEEremainder(heading - angle, 360)
            );
            final maxTurn : Float = rotationSpeed * dt;
            actor.gdObject.setAngle(((((jre.lang.JavaMath.roundD(angle + jre.lang.JavaMath.dmax(-maxTurn, jre.lang.JavaMath.dmin(maxTurn, turn)))).low) << 16) >> 16), actor);
        }
        actor.setPosition((jre.lang.JavaMath.roundD(this.x)).low, (jre.lang.JavaMath.roundD(this.y)).low, actor.getZP());
        actor.updateGDObject(0);
    }

    public function new() {
    }
}

