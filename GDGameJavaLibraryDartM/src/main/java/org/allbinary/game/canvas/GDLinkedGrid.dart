// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/IdentityHashMap.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstruction.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstanceSelection.dart';

// LinkTools searches expand from the targets through the caller's eligible objects. 
class GDLinkedGrid {
    static const String DISTANCE = "__linkTools.weightSum";
    

    GDLinkedGrid() {
    }
    

    static void enqueue(ArrayList open, Node node) {
        int left = 0;
        int right = open.size();
        while (left < right) {
            final int middle = jint((left + right)) ~/ 2;
            final Node current = open.get(middle);
            if (current.cost < node.cost || (current.cost == node.cost && current.depth < node.depth)) {
                right = middle;
            } else {
                left = middle + 1;
            }
        }
        open.add(left, node);
    }
    

    static bool pathAction(GDInstruction data, String operation) {
        data.collect(data.p(0), data.selection);
        final ArrayList terrain = ArrayList();
        final ArrayList destinations = ArrayList();
        if ((operation == "MoveTo")) {
            data.collect(data.p(2), terrain);
            data.collect(data.p(3), destinations);
        }
        bool result = false;
        for (data.selected = 0; data.selected < data.selection.size(); data.selected = jint(data.selected + 1)) {
            final GDGameLayer actor = data.selection.get(data.selected);
            if (actor.isDestroyed()) {
                continue;
            }
            if ((operation == "MoveTo")) {
                final dynamic motion = Motion();
                if (motion.route(data, actor, terrain, destinations, data.text(data.p(4)))) {
                    data.state.linkMotion.put(actor, motion);
                    result = true;
                } else {
                    data.state.linkMotion.remove(actor);
                }
                continue;
            }
            final dynamic motion = data.state.linkMotion.get(actor);
            if (motion == null) {
                continue;
            }
            if ((operation == "ForgetPath")) {
                data.state.linkMotion.remove(actor);
                result = true;
            } else if ((operation == "HasReachedNode") && motion.atNode || (operation == "HasReachedDestination") && motion.arrived() || (operation == "IsMoving") && motion.moving()) {
                result = true;
            }
        }
        return result;
    }
    

    static bool reach(GDInstruction data, int node, bool weighted) {
        final GDInstanceSelection matches = data.state.picks(node);
        matches.reset();
        final ArrayList candidates = ArrayList();
        data.collectScene(data.p(1), candidates);
        for (GDGameLayer layer in jiterate<GDGameLayer>(candidates)) {
            matches.consider(layer);
        }
        data.collect(data.p(1), candidates);
        final IdentityHashMap available = IdentityHashMap();
        for (GDGameLayer layer in jiterate<GDGameLayer>(candidates)) {
            if (!layer.isDestroyed()) {
                available.put(layer, true);
            }
        }
        final ArrayList targets = ArrayList();
        data.collect(data.p(2), targets);
        if (targets.isEmpty() || available.isEmpty()) {
            return false;
        }
        final String initial = (weighted ? data.text(data.p(3)) : "");
        final double limit = data.n((weighted ? 4 : 3));
        final String costClass = data.text(data.p((weighted ? 5 : 4)));
        final double maxDepth = (weighted ? data.n(6) : (Integer.MAX_VALUE).toDouble());
        final bool skipFirst = weighted && (("yes".toLowerCase() == data.p(7).toLowerCase()) || ("true".toLowerCase() == data.p(7).toLowerCase()));
        final String path = "linktools_Cost." + jstr(costClass);
        final ArrayList open = ArrayList();
        for (GDGameLayer target in jiterate<GDGameLayer>(targets)) {
            if (target.isDestroyed()) {
                continue;
            }
            final double start = (initial.isEmpty ? 0.0 : data.numericVariable(target.gdObject, initial));
            data.variables.set(target.gdObject, GDLinkedGrid.DISTANCE, start);
            GDLinkedGrid.enqueue(open, Node(target, start, 0));
        }
        bool found = false;
        while (!open.isEmpty()) {
            final Node current = open.removeIndex(open.size() - 1);
            if ((current.depth).toDouble() >= maxDepth) {
                continue;
            }
            final BasicArrayList links = current.layer.linkedGDGameLayerList;
            for (int i = 0; i < links.size(); i++) {
                final GDGameLayer next = jJavaCast<GDGameLayer>(links.get(i));
                if (!available.containsKey(next)) {
                    continue;
                }
                if (!costClass.isEmpty && !data.variables.has(next.gdObject, path)) {
                    continue;
                }
                final double terrain = (costClass.isEmpty ? 1.0 : data.numericVariable(next.gdObject, path));
                final double cost = (terrain == 0.0 || weighted ? terrain : 1.0);
                if (current.cost + cost > limit) {
                    continue;
                }
                final double sum = (skipFirst && current.depth == 0 ? current.cost : current.cost + cost);
                available.remove(next);
                matches.include(next);
                found = true;
                data.variables.set(next.gdObject, GDLinkedGrid.DISTANCE, sum);
                GDLinkedGrid.enqueue(open, Node(next, sum, jint(current.depth + 1)));
            }
        }
        return found;
    }
    

    static bool snap(GDInstruction data) {
        final double width = data.n(2);
        final double height = data.n(3);
        if (!(width > 0.0 && height > 0.0)) {
            return false;
        }
        final double offsetX = data.n(4);
        final double offsetY = data.n(5);
        data.collect(data.p(1), data.selection);
        for (GDGameLayer layer in jiterate<GDGameLayer>(data.selection)) {
            if (layer.isDestroyed()) {
                continue;
            }
            final double x = ((layer.gdObject.X()).toDouble() - offsetX) / width;
            final double y = ((layer.gdObject.Y()).toDouble() - offsetY) / height;
            int col = JMath.round(2.0 * x);
            int row = JMath.round(2.0 * y);
            if (((col + row)).remainder(2) != 0) {
                final double dx = x - (col).toDouble() * 0.5;
                final double dy = y - (row).toDouble() * 0.5;
                if ((dx).abs() > (dy).abs()) {
                    col += (dx > 0.0 ? 1 : -1);
                } else {
                    row += (dy > 0.0 ? 1 : -1);
                }
            }
            layer.setPosition(jint(JMath.round(offsetX + (col).toDouble() * 0.5 * width)), jint(JMath.round(offsetY + (row).toDouble() * 0.5 * height)), layer.getZP());
            layer.updateGDObject(0);
        }
        return true;
    }
    

    static bool linkIsometric(GDInstruction data) {
        final double width = data.n(3);
        final double height = data.n(4);
        if (!(width > 0.0 && height > 0.0)) {
            return false;
        }
        final bool diagonal = ("yes".toLowerCase() == data.p(5).toLowerCase()) || ("true".toLowerCase() == data.p(5).toLowerCase());
        final ArrayList neighbors = ArrayList();
        data.collect(data.p(1), data.selection);
        data.collect(data.p(2), neighbors);
        for (GDGameLayer source in jiterate<GDGameLayer>(data.selection)) {
            if (source.isDestroyed()) {
                continue;
            }
            for (GDGameLayer neighbor in jiterate<GDGameLayer>(neighbors)) {
                if (identical(source, neighbor) || neighbor.isDestroyed()) {
                    continue;
                }
                final double x = (jint((jint(source.gdObject.X() - (neighbor.gdObject.X() as int))).abs())).toDouble();
                final double y = (jint((jint(source.gdObject.Y() - (neighbor.gdObject.Y() as int))).abs())).toDouble();
                if (GDLinkedGrid.inCell(x - width * 0.5, y - height * 0.5, width, height) || (diagonal && (GDLinkedGrid.inCell(x - width, y, width, height) || GDLinkedGrid.inCell(x, y - height, width, height)))) {
                    GDInstruction.link(source, neighbor);
                }
            }
        }
        return true;
    }
    

    static bool inCell(double x, double y, double width, double height) {
        return (x).abs() / width + (y).abs() / height < 0.5;
    }
}

class Node {
    late GDGameLayer layer;
    double cost = 0.0;
    int depth = 0;

    // Java field initializers run after the base constructor
    void initFieldsNode() {
        
        
        
    }
        

        Node(GDGameLayer layer, double cost, int depth) {
            this.initFieldsNode();
            this.layer = layer;
            this.cost = cost;
            this.depth = depth;
        }
}

class Motion {
    late ArrayList path;
    int next = 0;
    double x = 0.0;
    double y = 0.0;
    double speed = 0.0;
    bool atNode = false;

    // Java field initializers run after the base constructor
    void initFieldsMotion() {
        this.path = ArrayList();
        this.next = 0;
        this.x = 0.0;
        this.y = 0.0;
        this.speed = 0.0;
        this.atNode = false;
    }

    Motion() {
        this.initFieldsMotion();
    }
        

        bool moving() {
            return this.next < this.path.size();
        }
        

        bool arrived() {
            return this.atNode && !this.moving();
        }
        

        bool route(GDInstruction data, GDGameLayer actor, ArrayList terrain, ArrayList destinations, dynamic costClass) {
            this.path.clear();
            this.next = 0;
            this.atNode = false;
            this.speed = 0.0;
            this.x = (actor.gdObject.X()).toDouble();
            this.y = (actor.gdObject.Y()).toDouble();
            final IdentityHashMap toward = IdentityHashMap();
            final IdentityHashMap available = IdentityHashMap();
            for (GDGameLayer cell in jiterate<GDGameLayer>(terrain)) {
                if (!cell.isDestroyed()) {
                    available.put(cell, true);
                }
            }
            final ArrayList open = ArrayList();
            for (GDGameLayer destination in jiterate<GDGameLayer>(destinations)) {
                if (!destination.isDestroyed()) {
                    open.add(Node(destination, 0.0, 0));
                    available.remove(destination);
                }
            }
            final String field = "linktools_Cost." + jstr(costClass);
            while (!open.isEmpty() && !toward.containsKey(actor)) {
                final Node current = open.removeIndex(open.size() - 1);
                final BasicArrayList linked = current.layer.linkedGDGameLayerList;
                for (int i = 0; i < linked.size(); i++) {
                    final GDGameLayer adjacent = jJavaCast<GDGameLayer>(linked.get(i));
                    if (identical(adjacent, actor)) {
                        toward.put(actor, current.layer);
                        break;
                    }
                    if (available.remove(adjacent) == null) {
                        continue;
                    }
                    if (!costClass.isEmpty && !data.variables.has(adjacent.gdObject, field)) {
                        continue;
                    }
                    final double weight = (costClass.isEmpty ? 1.0 : data.numericVariable(adjacent.gdObject, field));
                    toward.put(adjacent, current.layer);
                    GDLinkedGrid.enqueue(open, Node(adjacent, current.cost + weight, jint(current.depth + 1)));
                }
            }
            GDGameLayer step = actor;
            while (toward.containsKey(step)) {
                final GDGameLayer destination = toward.get(step);
                if (destination.gdObject.X() != step.gdObject.X() || destination.gdObject.Y() != step.gdObject.Y()) {
                    this.path.add(jTagJavaArray('INT', <int>[destination.gdObject.X(), destination.gdObject.Y()]));
                }
                step = destination;
            }
            return this.moving();
        }
        

        void step(GDGameLayer actor, int millis, double acceleration, double maximum, bool rotate, double rotationSpeed, double offset) {
            if (!this.moving()) {
                return;
            }
            final double dt = (millis).toDouble() / 1000.0;
            this.speed = JMath.minDouble(maximum, this.speed + acceleration * dt);
            final List<int> target = this.path.get(this.next);
            final double dx = (target[0]).toDouble() - this.x;
            final double dy = (target[1]).toDouble() - this.y;
            final double remaining = JMath.hypot(dx, dy);
            final double travel = this.speed * dt;
            this.atNode = remaining <= travel;
            if (this.atNode) {
                this.x = (target[0]).toDouble();
                this.y = (target[1]).toDouble();
                this.next = jint(this.next + 1);
                if (!this.moving()) {
                    this.speed = 0.0;
                }
            } else {
                this.x += dx * travel / remaining;
                this.y += dy * travel / remaining;
            }
            if (rotate) {
                final double heading = JMath.toDegrees(JMath.atan2(dy, dx)) + offset;
                final double angle = (actor.gdObject.Angle_Method()).toDouble();
                final double turn = JMath.IEEEremainder(heading - angle, 360.0);
                final double maxTurn = rotationSpeed * dt;
                actor.gdObject.setAngle(jshort(JMath.round(angle + JMath.maxDouble(-maxTurn, JMath.minDouble(maxTurn, turn)))), actor);
            }
            actor.setPosition(jint(JMath.round(this.x)), jint(JMath.round(this.y)), actor.getZP());
            actor.updateGDObject(0);
        }
}

