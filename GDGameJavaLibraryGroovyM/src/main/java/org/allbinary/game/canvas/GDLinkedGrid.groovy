/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.IdentityHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.util.BasicArrayList;

/** LinkTools searches expand from the targets through the caller's eligible objects. */
@groovy.transform.CompileStatic
final class GDLinkedGrid {
    @groovy.transform.PackageScope static final String DISTANCE = '__linkTools.weightSum';

    private GDLinkedGrid() {
    }

    private static final class Node {
        @groovy.transform.PackageScope final GDGameLayer layer;

        @groovy.transform.PackageScope final double cost;

        @groovy.transform.PackageScope final int depth;

        Node(final GDGameLayer layer, final double cost, final int depth) {
            this.@layer = layer;
            this.@cost = cost;
            this.@depth = depth;
        }

    }

    private static void enqueue(final ArrayList<Node> open, final Node node) {
        int left = 0;
        int right = open.size();
        while (left < right) {
            final int middle = Math.divideExact((left + right), 2);
            final Node current = open.get(middle);
            if (current.@cost < node.@cost || (current.@cost == node.@cost && current.@depth < node.@depth)) {
                right = middle;
            } else {
                left = middle + 1;
            }
        }
        open.add(left, node);
    }

    /** Follow the best route from the actor to a destination. Store coordinates rather      * than sprite references since the selection markers are deleted after MoveTo. */
    static final class Motion {
        private final ArrayList<int[]> path = new ArrayList<>();

        private int next;

        private double x;

        private double y;

        private double speed;

        @groovy.transform.PackageScope boolean atNode;

        @groovy.transform.PackageScope boolean moving() {
            return this.next < this.path.size();
        }

        @groovy.transform.PackageScope boolean arrived() {
            return this.atNode && !this.moving();
        }

        @groovy.transform.PackageScope boolean route(final GDInstruction data, final GDGameLayer actor, final ArrayList<GDGameLayer> terrain, final ArrayList<GDGameLayer> destinations, final String costClass) throws Exception {
            this.path.clear();
            this.@next = 0;
            this.@atNode = false;
            this.@speed = 0;
            this.@x = actor.@gdObject.X();
            this.@y = actor.@gdObject.Y();
            final IdentityHashMap<GDGameLayer, GDGameLayer> toward = new IdentityHashMap<>();
            final IdentityHashMap<GDGameLayer, Boolean> available = new IdentityHashMap<>();
            for (final GDGameLayer cell : terrain) {
                if (!cell.isDestroyed()) {
                    available.put(cell, Boolean.TRUE);
                }
            }
            final ArrayList<Node> open = new ArrayList<>();
            for (final GDGameLayer destination : destinations) {
                if (!destination.isDestroyed()) {
                    open.add(new Node(destination, 0, 0));
                    available.remove(destination);
                }
            }
            final String field = 'linktools_Cost.' + costClass;
            while (!open.isEmpty() && !toward.containsKey(actor)) {
                final Node current = open.remove(open.size() - 1);
                final BasicArrayList linked = current.@layer.@linkedGDGameLayerList;
                for (int i = 0; i < linked.size(); i++) {
                    final GDGameLayer adjacent = ((GDGameLayer) linked.get(i));
                    if (adjacent === actor) {
                        toward.put(actor, current.@layer);
                        break;
                    }
                    if (available.remove(adjacent) == null) {
                        continue;
                    }
                    if (!costClass.isEmpty() && !data.@variables.has(adjacent.@gdObject, field)) {
                        continue;
                    }
                    final double weight = costClass.isEmpty() ? 1 : data.numericVariable(adjacent.@gdObject, field);
                    toward.put(adjacent, current.@layer);
                    GDLinkedGrid.enqueue(open, new Node(adjacent, current.@cost + weight, current.@depth + 1));
                }
            }
            GDGameLayer step = actor;
            while (toward.containsKey(step)) {
                final GDGameLayer destination = toward.get(step);
                if (destination.@gdObject.X() != step.@gdObject.X() || destination.@gdObject.Y() != step.@gdObject.Y()) {
                    this.path.add(new int[] {destination.@gdObject.X(), destination.@gdObject.Y()});
                }
                step = destination;
            }
            return this.moving();
        }

        @groovy.transform.PackageScope void step(final GDGameLayer actor, final long millis, final double acceleration, final double maximum, final boolean rotate, final double rotationSpeed, final double offset) throws Exception {
            if (!this.moving()) {
                return;
            }
            final double dt = millis / 1000.0d;
            this.@speed = Math.min(maximum, this.speed + acceleration * dt);
            final int[] target = this.path.get(this.next);
            final double dx = target[0] - this.x;
            final double dy = target[1] - this.y;
            final double remaining = Math.hypot(dx, dy);
            final double travel = this.speed * dt;
            this.@atNode = remaining <= travel;
            if (this.atNode) {
                this.@x = target[0];
                this.@y = target[1];
                this.next++;
                if (!this.moving()) {
                    this.@speed = 0;
                }
            } else {
                this.@x += dx * travel / remaining;
                this.@y += dy * travel / remaining;
            }
            if (rotate) {
                final double heading = Math.toDegrees(Math.atan2(dy, dx)) + offset;
                final double angle = actor.@gdObject.Angle();
                final double turn = Math.IEEEremainder(heading - angle, 360);
                final double maxTurn = rotationSpeed * dt;
                actor.@gdObject.setAngle(((short) Math.round(angle + Math.max(-maxTurn, Math.min(maxTurn, turn)))), actor);
            }
            actor.setPosition(((int) Math.round(this.x)), ((int) Math.round(this.y)), actor.getZP());
            actor.updateGDObject(0);
        }

    }

    @groovy.transform.PackageScope static boolean pathAction(final GDInstruction data, final String operation) throws Exception {
        data.collect(data.p(0), data.@selection);
        final ArrayList<GDGameLayer> terrain = new ArrayList<>();
        final ArrayList<GDGameLayer> destinations = new ArrayList<>();
        if (operation.equals('MoveTo')) {
            data.collect(data.p(2), terrain);
            data.collect(data.p(3), destinations);
        }
        boolean result = false;
        for (data.@selected = 0; data.@selected < data.@selection.size(); data.@selected++) {
            final GDGameLayer actor = data.@selection.get(data.@selected);
            if (actor.isDestroyed()) {
                continue;
            }
            if (operation.equals('MoveTo')) {
                final Motion motion = new Motion();
                if (motion.route(data, actor, terrain, destinations, data.text(data.p(4)))) {
                    data.@state.@linkMotion.put(actor, motion);
                    result = true;
                } else {
                    data.@state.@linkMotion.remove(actor);
                }
                continue;
            }
            final Motion motion = data.@state.@linkMotion.get(actor);
            if (motion == null) {
                continue;
            }
            if (operation.equals('ForgetPath')) {
                data.@state.@linkMotion.remove(actor);
                result = true;
            } else if (operation.equals('HasReachedNode') && motion.@atNode || operation.equals('HasReachedDestination') && motion.arrived() || operation.equals('IsMoving') && motion.moving()) {
                result = true;
            }
        }
        return result;
    }

    @groovy.transform.PackageScope static boolean reach(final GDInstruction data, final int node, final boolean weighted) throws Exception {
        final GDInstanceSelection matches = data.@state.picks(node);
        matches.reset();
        final ArrayList<GDGameLayer> candidates = new ArrayList<>();
        data.collectScene(data.p(1), candidates);
        for (final GDGameLayer layer : candidates) {
            matches.consider(layer);
        }
        data.collect(data.p(1), candidates);
        final IdentityHashMap<GDGameLayer, Boolean> available = new IdentityHashMap<>();
        for (final GDGameLayer layer : candidates) {
            if (!layer.isDestroyed()) {
                available.put(layer, Boolean.TRUE);
            }
        }
        final ArrayList<GDGameLayer> targets = new ArrayList<>();
        data.collect(data.p(2), targets);
        if (targets.isEmpty() || available.isEmpty()) {
            return false;
        }
        final String initial = weighted ? data.text(data.p(3)) : '';
        final double limit = data.n(weighted ? 4 : 3);
        final String costClass = data.text(data.p(weighted ? 5 : 4));
        final double maxDepth = weighted ? data.n(6) : Integer.MAX_VALUE;
        final boolean skipFirst = weighted && ('yes'.equalsIgnoreCase(data.p(7)) || 'true'.equalsIgnoreCase(data.p(7)));
        final String path = 'linktools_Cost.' + costClass;
        final ArrayList<Node> open = new ArrayList<>();
        for (final GDGameLayer target : targets) {
            if (target.isDestroyed()) {
                continue;
            }
            final double start = initial.isEmpty() ? 0 : data.numericVariable(target.@gdObject, initial);
            data.@variables.set(target.@gdObject, GDLinkedGrid.DISTANCE, start);
            GDLinkedGrid.enqueue(open, new Node(target, start, 0));
        }
        boolean found = false;
        while (!open.isEmpty()) {
            final Node current = open.remove(open.size() - 1);
            if (current.@depth >= maxDepth) {
                continue;
            }
            final BasicArrayList links = current.@layer.@linkedGDGameLayerList;
            for (int i = 0; i < links.size(); i++) {
                final GDGameLayer next = ((GDGameLayer) links.get(i));
                if (!available.containsKey(next)) {
                    continue;
                }
                if (!costClass.isEmpty() && !data.@variables.has(next.@gdObject, path)) {
                    continue;
                }
                final double terrain = costClass.isEmpty() ? 1 : data.numericVariable(next.@gdObject, path);
                final double cost = terrain == 0 || weighted ? terrain : 1;
                // The extension checks affordability before waiving the starting cell's cost.
                if (current.@cost + cost > limit) {
                    continue;
                }
                final double sum = skipFirst && current.@depth == 0 ? current.@cost : current.@cost + cost;
                available.remove(next);
                matches.include(next);
                found = true;
                data.@variables.set(next.@gdObject, GDLinkedGrid.DISTANCE, sum);
                GDLinkedGrid.enqueue(open, new Node(next, sum, current.@depth + 1));
            }
        }
        return found;
    }

    @groovy.transform.PackageScope static boolean snap(final GDInstruction data) throws Exception {
        final double width = data.n(2);
        final double height = data.n(3);
        if (!(width > 0 && height > 0)) {
            return false;
        }
        final double offsetX = data.n(4);
        final double offsetY = data.n(5);
        data.collect(data.p(1), data.@selection);
        for (final GDGameLayer layer : data.@selection) {
            if (layer.isDestroyed()) {
                continue;
            }
            final double x = (layer.@gdObject.X() - offsetX) / width;
            final double y = (layer.@gdObject.Y() - offsetY) / height;
            long col = Math.round(2 * x);
            long row = Math.round(2 * y);
            if ((col + row) % 2 != 0) {
                final double dx = x - col * 0.5d;
                final double dy = y - row * 0.5d;
                if (Math.abs(dx) > Math.abs(dy)) {
                    col += dx > 0 ? 1 : -1;
                } else {
                    row += dy > 0 ? 1 : -1;
                }
            }
            layer.setPosition(((int) Math.round(offsetX + col * 0.5d * width)), ((int) Math.round(offsetY + row * 0.5d * height)), layer.getZP());
            layer.updateGDObject(0);
        }
        return true;
    }

    @groovy.transform.PackageScope static boolean linkIsometric(final GDInstruction data) throws Exception {
        final double width = data.n(3);
        final double height = data.n(4);
        if (!(width > 0 && height > 0)) {
            return false;
        }
        final boolean diagonal = 'yes'.equalsIgnoreCase(data.p(5)) || 'true'.equalsIgnoreCase(data.p(5));
        final ArrayList<GDGameLayer> neighbors = new ArrayList<>();
        data.collect(data.p(1), data.@selection);
        data.collect(data.p(2), neighbors);
        // Diamond cells have their origin at the center. Half-pixel rows may round either way.
        for (final GDGameLayer source : data.@selection) {
            if (source.isDestroyed()) {
                continue;
            }
            for (final GDGameLayer neighbor : neighbors) {
                if (source === neighbor || neighbor.isDestroyed()) {
                    continue;
                }
                final double x = Math.abs(source.@gdObject.X() - neighbor.@gdObject.X());
                final double y = Math.abs(source.@gdObject.Y() - neighbor.@gdObject.Y());
                if (GDLinkedGrid.inCell(x - width * 0.5d, y - height * 0.5d, width, height) || (diagonal && (GDLinkedGrid.inCell(x - width, y, width, height) || GDLinkedGrid.inCell(x, y - height, width, height)))) {
                    GDInstruction.link(source, neighbor);
                }
            }
        }
        return true;
    }

    private static boolean inCell(final double x, final double y, final double width, final double height) {
        return Math.abs(x) / width + Math.abs(y) / height < 0.5d;
    }

}


