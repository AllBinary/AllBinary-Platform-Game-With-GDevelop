// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.canvas;

// LinkTools searches expand from the targets through the caller's eligible objects. 
public class GDLinkedGrid
{
    public const string DISTANCE = "__linkTools.weightSum";
    private GDLinkedGrid()
    {
    }

    public class Node
    {
        public readonly GDGameLayer layer;
        public readonly double cost;
        public readonly int depth;
        public Node(GDGameLayer layer, double cost, int depth)
        {
            this.layer = layer;
            this.cost = cost;
            this.depth = depth;
        }

    }
    private static void enqueue(ArrayList<Node> open, Node node)
    {
        int left = 0;
        int right = open.size();
        while (left < right) {
            int middle = (left + right) / 2;
            Node current = open.get(middle);
            if (current.cost < node.cost || (current.cost == node.cost && current.depth < node.depth)) {
                right = middle;
            } else {
                left = middle + 1;
            }
        }
        open.add(left, node);
    }

    public class Motion
    {
        internal readonly ArrayList<int[]> path = new ArrayList<int[]>();
        internal int next = 0;
        internal double x = 0.0;
        internal double y = 0.0;
        internal double speed = 0.0;
        public bool atNode = false;
        public virtual bool moving()
        {
            return this.next < this.path.size();
        }

        public virtual bool arrived()
        {
            return this.atNode && !this.moving();
        }

        // throws Exception
        public virtual bool route(GDInstruction data, GDGameLayer actor, ArrayList<GDGameLayer> terrain, ArrayList<GDGameLayer> destinations, string costClass)
        {
            this.path.clear();
            this.next = 0;
            this.atNode = false;
            this.speed = 0.0;
            this.x = actor.gdObject.X();
            this.y = actor.gdObject.Y();
            IdentityHashMap<GDGameLayer, GDGameLayer> toward = new IdentityHashMap<GDGameLayer, GDGameLayer>();
            IdentityHashMap<GDGameLayer, bool?> available = new IdentityHashMap<GDGameLayer, bool?>();
            foreach (GDGameLayer cell in terrain) {
                if (!cell.isDestroyed()) {
                    available.put(cell, true);
                }
            }
            ArrayList<Node> open = new ArrayList<Node>();
            foreach (GDGameLayer destination_swtLocal0 in destinations) {
                if (!destination_swtLocal0.isDestroyed()) {
                    open.add(new Node(destination_swtLocal0, 0, 0));
                    available.remove(destination_swtLocal0);
                }
            }
            string field = "linktools_Cost." + JavaText.of(costClass);
            while (!open.isEmpty() && !toward.containsKey(actor)) {
                Node current = open.remove(open.size() - 1);
                BasicArrayList linked = current.layer.linkedGDGameLayerList;
                for (int i = 0; i < linked.size(); i++) {
                    GDGameLayer adjacent = ((GDGameLayer) linked.get(i));
                    if (adjacent == actor) {
                        toward.put(actor, current.layer);
                        break;
                    }
                    if (available.remove(adjacent) == null) {
                        continue;
                    }
                    if (!(costClass.Length == 0) && !data.variables.has(adjacent.gdObject, field)) {
                        continue;
                    }
                    double weight = ((costClass.Length == 0) ? 1 : data.numericVariable(adjacent.gdObject, field));
                    toward.put(adjacent, current.layer);
                    GDLinkedGrid.enqueue(open, new Node(adjacent, current.cost + weight, current.depth + 1));
                }
            }
            GDGameLayer step = actor;
            while (toward.containsKey(step)) {
                GDGameLayer destination_swtLocal1 = toward.get(step);
                if (destination_swtLocal1.gdObject.X() != step.gdObject.X() || destination_swtLocal1.gdObject.Y() != step.gdObject.Y()) {
                    this.path.add(new int[] { destination_swtLocal1.gdObject.X(), destination_swtLocal1.gdObject.Y() });
                }
                step = destination_swtLocal1;
            }
            return this.moving();
        }

        // throws Exception
        public virtual void step(GDGameLayer actor, long millis, double acceleration, double maximum, bool rotate, double rotationSpeed, double offset)
        {
            if (!this.moving()) {
                return;
            }
            double dt = ((double) millis) / 1000.0;
            this.speed = Math.Min(maximum, this.speed + acceleration * dt);
            int[] target = this.path.get(this.next);
            double dx = ((double) target[0]) - this.x;
            double dy = ((double) target[1]) - this.y;
            double remaining = global::java.lang.JavaMath.hypot(dx, dy);
            double travel = this.speed * dt;
            this.atNode = remaining <= travel;
            if (this.atNode) {
                this.x = ((double) target[0]);
                this.y = ((double) target[1]);
                this.next++;
                if (!this.moving()) {
                    this.speed = 0.0;
                }
            } else {
                this.x += dx * travel / remaining;
                this.y += dy * travel / remaining;
            }
            if (rotate) {
                double heading = ((Math.Atan2(dy, dx)) * 57.29577951308232) + offset;
                double angle = actor.gdObject.Angle();
                double turn = global::java.lang.JavaMath.IEEEremainder(heading - angle, 360);
                double maxTurn = rotationSpeed * dt;
                actor.gdObject.setAngle(((short) global::java.lang.JavaMath.round(angle + Math.Max(-maxTurn, Math.Min(maxTurn, turn)))), actor);
            }
            actor.setPosition(((int) global::java.lang.JavaMath.round(this.x)), ((int) global::java.lang.JavaMath.round(this.y)), actor.getZP());
            actor.updateGDObject(0);
        }

    }
    // throws Exception
    public static bool pathAction(GDInstruction data, string operation)
    {
        data.collect(data.p(0), data.selection);
        ArrayList<GDGameLayer> terrain = new ArrayList<GDGameLayer>();
        ArrayList<GDGameLayer> destinations = new ArrayList<GDGameLayer>();
        if (operation.Equals("MoveTo")) {
            data.collect(data.p(2), terrain);
            data.collect(data.p(3), destinations);
        }
        bool result = false;
        for (data.selected = 0; data.selected < data.selection.size(); data.selected++) {
            GDGameLayer actor = data.selection.get(data.selected);
            if (actor.isDestroyed()) {
                continue;
            }
            if (operation.Equals("MoveTo")) {
                Motion motion_swtLocal2 = new Motion();
                if (motion_swtLocal2.route(data, actor, terrain, destinations, data.text(data.p(4)))) {
                    data.state.linkMotion.put(actor, motion_swtLocal2);
                    result = true;
                } else {
                    data.state.linkMotion.remove(actor);
                }
                continue;
            }
            Motion motion_swtLocal3 = data.state.linkMotion.get(actor);
            if (motion_swtLocal3 == null) {
                continue;
            }
            if (operation.Equals("ForgetPath")) {
                data.state.linkMotion.remove(actor);
                result = true;
            } else if (operation.Equals("HasReachedNode") && motion_swtLocal3.atNode || operation.Equals("HasReachedDestination") && motion_swtLocal3.arrived() || operation.Equals("IsMoving") && motion_swtLocal3.moving()) {
                result = true;
            }
        }
        return result;
    }

    // throws Exception
    public static bool reach(GDInstruction data, int node, bool weighted)
    {
        GDInstanceSelection matches = data.state.picks(node);
        matches.reset();
        ArrayList<GDGameLayer> candidates = new ArrayList<GDGameLayer>();
        data.collectScene(data.p(1), candidates);
        foreach (GDGameLayer layer_swtLocal4 in candidates) {
            matches.consider(layer_swtLocal4);
        }
        data.collect(data.p(1), candidates);
        IdentityHashMap<GDGameLayer, bool?> available = new IdentityHashMap<GDGameLayer, bool?>();
        foreach (GDGameLayer layer_swtLocal5 in candidates) {
            if (!layer_swtLocal5.isDestroyed()) {
                available.put(layer_swtLocal5, true);
            }
        }
        ArrayList<GDGameLayer> targets = new ArrayList<GDGameLayer>();
        data.collect(data.p(2), targets);
        if (targets.isEmpty() || available.isEmpty()) {
            return false;
        }
        string initial = (weighted ? data.text(data.p(3)) : "");
        double limit = data.n((weighted ? 4 : 3));
        string costClass = data.text(data.p((weighted ? 5 : 4)));
        double maxDepth = (weighted ? data.n(6) : int.MaxValue);
        bool skipFirst = weighted && (string.Equals("yes", data.p(7), StringComparison.OrdinalIgnoreCase) || string.Equals("true", data.p(7), StringComparison.OrdinalIgnoreCase));
        string path = "linktools_Cost." + JavaText.of(costClass);
        ArrayList<Node> open = new ArrayList<Node>();
        foreach (GDGameLayer target in targets) {
            if (target.isDestroyed()) {
                continue;
            }
            double start = ((initial.Length == 0) ? 0 : data.numericVariable(target.gdObject, initial));
            data.variables.set(target.gdObject, GDLinkedGrid.DISTANCE, start);
            GDLinkedGrid.enqueue(open, new Node(target, start, 0));
        }
        bool found = false;
        while (!open.isEmpty()) {
            Node current = open.remove(open.size() - 1);
            if (current.depth >= maxDepth) {
                continue;
            }
            BasicArrayList links = current.layer.linkedGDGameLayerList;
            for (int i = 0; i < links.size(); i++) {
                GDGameLayer next = ((GDGameLayer) links.get(i));
                if (!available.containsKey(next)) {
                    continue;
                }
                if (!(costClass.Length == 0) && !data.variables.has(next.gdObject, path)) {
                    continue;
                }
                double terrain = ((costClass.Length == 0) ? 1 : data.numericVariable(next.gdObject, path));
                double cost = (terrain == 0.0 || weighted ? terrain : 1);
                if (current.cost + cost > limit) {
                    continue;
                }
                double sum = (skipFirst && current.depth == 0 ? current.cost : current.cost + cost);
                available.remove(next);
                matches.include(next);
                found = true;
                data.variables.set(next.gdObject, GDLinkedGrid.DISTANCE, sum);
                GDLinkedGrid.enqueue(open, new Node(next, sum, current.depth + 1));
            }
        }
        return found;
    }

    // throws Exception
    public static bool snap(GDInstruction data)
    {
        double width = data.n(2);
        double height = data.n(3);
        if (!(width > 0.0 && height > 0.0)) {
            return false;
        }
        double offsetX = data.n(4);
        double offsetY = data.n(5);
        data.collect(data.p(1), data.selection);
        foreach (GDGameLayer layer in data.selection) {
            if (layer.isDestroyed()) {
                continue;
            }
            double x = (layer.gdObject.X() - offsetX) / width;
            double y = (layer.gdObject.Y() - offsetY) / height;
            long col = global::java.lang.JavaMath.round(2.0 * x);
            long row = global::java.lang.JavaMath.round(2.0 * y);
            if ((col + row) % 2L != 0L) {
                double dx = x - ((double) col) * 0.5;
                double dy = y - ((double) row) * 0.5;
                if (JavaOps.abs(dx) > JavaOps.abs(dy)) {
                    col += (dx > 0.0 ? 1 : -1);
                } else {
                    row += (dy > 0.0 ? 1 : -1);
                }
            }
            layer.setPosition(((int) global::java.lang.JavaMath.round(offsetX + ((double) col) * 0.5 * width)), ((int) global::java.lang.JavaMath.round(offsetY + ((double) row) * 0.5 * height)), layer.getZP());
            layer.updateGDObject(0);
        }
        return true;
    }

    // throws Exception
    public static bool linkIsometric(GDInstruction data)
    {
        double width = data.n(3);
        double height = data.n(4);
        if (!(width > 0.0 && height > 0.0)) {
            return false;
        }
        bool diagonal = string.Equals("yes", data.p(5), StringComparison.OrdinalIgnoreCase) || string.Equals("true", data.p(5), StringComparison.OrdinalIgnoreCase);
        ArrayList<GDGameLayer> neighbors = new ArrayList<GDGameLayer>();
        data.collect(data.p(1), data.selection);
        data.collect(data.p(2), neighbors);
        foreach (GDGameLayer source in data.selection) {
            if (source.isDestroyed()) {
                continue;
            }
            foreach (GDGameLayer neighbor in neighbors) {
                if (source == neighbor || neighbor.isDestroyed()) {
                    continue;
                }
                double x = JavaOps.abs(source.gdObject.X() - neighbor.gdObject.X());
                double y = JavaOps.abs(source.gdObject.Y() - neighbor.gdObject.Y());
                if (GDLinkedGrid.inCell(x - width * 0.5, y - height * 0.5, width, height) || (diagonal && (GDLinkedGrid.inCell(x - width, y, width, height) || GDLinkedGrid.inCell(x, y - height, width, height)))) {
                    GDInstruction.link(source, neighbor);
                }
            }
        }
        return true;
    }

    private static bool inCell(double x, double y, double width, double height)
    {
        return JavaOps.abs(x) / width + JavaOps.abs(y) / height < 0.5;
    }

}

