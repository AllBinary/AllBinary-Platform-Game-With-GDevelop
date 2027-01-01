// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDLinkedGrid;

import jall;
static import java_util_ArrayList;
static import java_util_IdentityHashMap;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_canvas_GDInstruction;
static import org_allbinary_game_canvas_GDInstanceSelection;

//LinkTools searches expand from the targets through the caller's eligible objects.
final class GDLinkedGrid : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias IdentityHashMap = java_util_IdentityHashMap.IdentityHashMap;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDInstruction = org_allbinary_game_canvas_GDInstruction.GDInstruction;
    alias GDInstanceSelection = org_allbinary_game_canvas_GDInstanceSelection.GDInstanceSelection;
    enum string DISTANCE = "__linkTools.weightSum";
    

    this()
    {
    }
    

    static void enqueue(ArrayList open, GDLinkedGrid.Node node)
    {
        int left = 0;
        int right = open.size();
        while (left < right) {
            int middle = (left + right) / 2;
            GDLinkedGrid.Node current = jcast!(GDLinkedGrid.Node)(open.get(middle));
            if (current.cost < node.cost || (current.cost == node.cost && current.depth < node.depth)) {
                right = middle;
            } else {
                left = middle + 1;
            }
        }
        open.add(left, node);
    }
    

    static bool pathAction(GDInstruction data, string operation)
    {
        data.collect(data.p(0), data.selection);
        ArrayList terrain = new ArrayList();
        ArrayList destinations = new ArrayList();
        if (jstring_equals(operation, "MoveTo")) {
            data.collect(data.p(2), terrain);
            data.collect(data.p(3), destinations);
        }
        bool result = false;
        for (data.selected_jfield = 0; data.selected_jfield < data.selection.size(); data.selected_jfield++) {
            GDGameLayer actor = jcast!(GDGameLayer)(data.selection.get(data.selected_jfield));
            if (actor.isDestroyed()) {
                continue;
            }
            if (jstring_equals(operation, "MoveTo")) {
                GDLinkedGrid.Motion motion = new GDLinkedGrid.Motion();
                if (motion.route(data, actor, terrain, destinations, data.text(data.p(4)))) {
                    data.state.linkMotion.put(actor, motion);
                    result = true;
                } else {
                    data.state.linkMotion.remove(actor);
                }
                continue;
            }
            GDLinkedGrid.Motion motion = jcast!(GDLinkedGrid.Motion)(data.state.linkMotion.get(actor));
            if (motion is null) {
                continue;
            }
            if (jstring_equals(operation, "ForgetPath")) {
                data.state.linkMotion.remove(actor);
                result = true;
            } else if (jstring_equals(operation, "HasReachedNode") && motion.atNode || jstring_equals(operation, "HasReachedDestination") && motion.arrived() || jstring_equals(operation, "IsMoving") && motion.moving()) {
                result = true;
            }
        }
        return result;
    }
    

    static bool reach(GDInstruction data, int node, bool weighted)
    {
        GDInstanceSelection matches = data.state.picks(node);
        matches.reset();
        ArrayList candidates = new ArrayList();
        data.collectScene(data.p(1), candidates);
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(candidates)) {
            matches.consider(layer);
        }
        data.collect(data.p(1), candidates);
        IdentityHashMap available = new IdentityHashMap();
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(candidates)) {
            if (!layer.isDestroyed()) {
                available.put(layer, Boolean.TRUE);
            }
        }
        ArrayList targets = new ArrayList();
        data.collect(data.p(2), targets);
        if (targets.isEmpty() || available.isEmpty()) {
            return false;
        }
        string initial = (weighted ? data.text(data.p(3)) : "");
        double limit = data.n((weighted ? 4 : 3));
        string costClass = data.text(data.p((weighted ? 5 : 4)));
        double maxDepth = (weighted ? data.n(6) : Integer.MAX_VALUE);
        bool skipFirst = weighted && (jstring_equalsIgnoreCase("yes", data.p(7)) || jstring_equalsIgnoreCase("true", data.p(7)));
        string path = "linktools_Cost." ~ jstr(costClass);
        ArrayList open = new ArrayList();
        foreach (GDGameLayer target; jiterableOf!(GDGameLayer)(targets)) {
            if (target.isDestroyed()) {
                continue;
            }
            double start = (jstring_isEmpty(initial) ? 0 : data.numericVariable(target.gdObject, initial));
            data.variables.set(target.gdObject, GDLinkedGrid.DISTANCE, Double.valueOf(start));
            GDLinkedGrid.enqueue(open, new GDLinkedGrid.Node(target, start, 0));
        }
        bool found = false;
        while (!open.isEmpty()) {
            GDLinkedGrid.Node current = jcast!(GDLinkedGrid.Node)(open.remove(open.size() - 1));
            if (current.depth >= maxDepth) {
                continue;
            }
            BasicArrayList links = current.layer.linkedGDGameLayerList;
            for (int i = 0; i < links.size(); i++) {
                GDGameLayer next = jcast!(GDGameLayer)(links.get(i));
                if (!available.containsKey(next)) {
                    continue;
                }
                if (!jstring_isEmpty(costClass) && !data.variables.has(next.gdObject, path)) {
                    continue;
                }
                double terrain = (jstring_isEmpty(costClass) ? 1 : data.numericVariable(next.gdObject, path));
                double cost = (terrain == 0.0 || weighted ? terrain : 1);
                if (current.cost + cost > limit) {
                    continue;
                }
                double sum = (skipFirst && current.depth == 0 ? current.cost : current.cost + cost);
                available.remove(next);
                matches.include(next);
                found = true;
                data.variables.set(next.gdObject, GDLinkedGrid.DISTANCE, Double.valueOf(sum));
                GDLinkedGrid.enqueue(open, new GDLinkedGrid.Node(next, sum, current.depth + 1));
            }
        }
        return found;
    }
    

    static bool snap(GDInstruction data)
    {
        double width = data.n(2);
        double height = data.n(3);
        if (!(width > 0.0 && height > 0.0)) {
            return false;
        }
        double offsetX = data.n(4);
        double offsetY = data.n(5);
        data.collect(data.p(1), data.selection);
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(data.selection)) {
            if (layer.isDestroyed()) {
                continue;
            }
            double x = (cast(double) (layer.gdObject.X()) - offsetX) / width;
            double y = (cast(double) (layer.gdObject.Y()) - offsetY) / height;
            long col = Math.round(2.0 * x);
            long row = Math.round(2.0 * y);
            if ((col + row) % 2L != 0L) {
                double dx = x - cast(double) (col) * 0.5;
                double dy = y - cast(double) (row) * 0.5;
                if (Math.abs(dx) > Math.abs(dy)) {
                    col += (dx > 0.0 ? 1 : -1);
                } else {
                    row += (dy > 0.0 ? 1 : -1);
                }
            }
            layer.setPosition(jprim!(int)(Math.round(offsetX + cast(double) (col) * 0.5 * width)), jprim!(int)(Math.round(offsetY + cast(double) (row) * 0.5 * height)), layer.getZP());
            layer.updateGDObject(0);
        }
        return true;
    }
    

    static bool linkIsometric(GDInstruction data)
    {
        double width = data.n(3);
        double height = data.n(4);
        if (!(width > 0.0 && height > 0.0)) {
            return false;
        }
        bool diagonal = jstring_equalsIgnoreCase("yes", data.p(5)) || jstring_equalsIgnoreCase("true", data.p(5));
        ArrayList neighbors = new ArrayList();
        data.collect(data.p(1), data.selection);
        data.collect(data.p(2), neighbors);
        foreach (GDGameLayer source; jiterableOf!(GDGameLayer)(data.selection)) {
            if (source.isDestroyed()) {
                continue;
            }
            foreach (GDGameLayer neighbor; jiterableOf!(GDGameLayer)(neighbors)) {
                if (source is neighbor || neighbor.isDestroyed()) {
                    continue;
                }
                double x = Math.abs(source.gdObject.X() - neighbor.gdObject.X());
                double y = Math.abs(source.gdObject.Y() - neighbor.gdObject.Y());
                if (GDLinkedGrid.inCell(x - width * 0.5, y - height * 0.5, width, height) || (diagonal && (GDLinkedGrid.inCell(x - width, y, width, height) || GDLinkedGrid.inCell(x, y - height, width, height)))) {
                    GDInstruction.link(source, neighbor);
                }
            }
        }
        return true;
    }
    

    static bool inCell(double x, double y, double width, double height)
    {
        return Math.abs(x) / width + Math.abs(y) / height < 0.5;
    }

    static final class Node : JObjectBase
    {
        GDGameLayer layer; alias layer_jfield = layer;
        double cost = 0; alias cost_jfield = cost;
        int depth; alias depth_jfield = depth;
        

        this(GDGameLayer layer, double cost, int depth)
        {
            this.layer = layer;
            this.cost = cost;
            this.depth = depth;
        }
    }

    static final class Motion : JObjectBase
    {
        private ArrayList path; alias path_jfield = path;
        private int next; alias next_jfield = next;
        private double x = 0; alias x_jfield = x;
        private double y = 0; alias y_jfield = y;
        private double speed = 0; alias speed_jfield = speed;
        bool atNode; alias atNode_jfield = atNode;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Motion()
    {
        this.path = new ArrayList();
    }

    this()
    {
        this.jfields_Motion();
    }
        

        bool moving()
        {
            return this.next < this.path.size();
        }
        

        bool arrived()
        {
            return this.atNode && !this.moving();
        }
        

        bool route(GDInstruction data, GDGameLayer actor, ArrayList terrain, ArrayList destinations, string costClass)
        {
            this.path.clear();
            this.next = 0;
            this.atNode = false;
            this.speed = 0.0;
            this.x = cast(double) (actor.gdObject.X());
            this.y = cast(double) (actor.gdObject.Y());
            IdentityHashMap toward = new IdentityHashMap();
            IdentityHashMap available = new IdentityHashMap();
            foreach (GDGameLayer cell; jiterableOf!(GDGameLayer)(terrain)) {
                if (!cell.isDestroyed()) {
                    available.put(cell, Boolean.TRUE);
                }
            }
            ArrayList open = new ArrayList();
            foreach (GDGameLayer destination; jiterableOf!(GDGameLayer)(destinations)) {
                if (!destination.isDestroyed()) {
                    open.add(new GDLinkedGrid.Node(destination, 0, 0));
                    available.remove(destination);
                }
            }
            string field = "linktools_Cost." ~ jstr(costClass);
            while (!open.isEmpty() && !toward.containsKey(actor)) {
                GDLinkedGrid.Node current = jcast!(GDLinkedGrid.Node)(open.remove(open.size() - 1));
                BasicArrayList linked = current.layer.linkedGDGameLayerList;
                for (int i = 0; i < linked.size(); i++) {
                    GDGameLayer adjacent = jcast!(GDGameLayer)(linked.get(i));
                    if (adjacent is actor) {
                        toward.put(actor, current.layer);
                        break;
                    }
                    if ((jcast!(Boolean)(available.remove(adjacent))) is null) {
                        continue;
                    }
                    if (!jstring_isEmpty(costClass) && !data.variables.has(adjacent.gdObject, field)) {
                        continue;
                    }
                    double weight = (jstring_isEmpty(costClass) ? 1 : data.numericVariable(adjacent.gdObject, field));
                    toward.put(adjacent, current.layer);
                    GDLinkedGrid.enqueue(open, new GDLinkedGrid.Node(adjacent, current.cost + weight, current.depth + 1));
                }
            }
            GDGameLayer step = actor;
            while (toward.containsKey(step)) {
                GDGameLayer destination = jcast!(GDGameLayer)(toward.get(step));
                if (destination.gdObject.X() != step.gdObject.X() || destination.gdObject.Y() != step.gdObject.Y()) {
                    this.path.add(jboxAny(jtyped(cast(int[])[destination.gdObject.X(), destination.gdObject.Y()])));
                }
                step = destination;
            }
            return this.moving();
        }
        

        void step(GDGameLayer actor, long millis, double acceleration, double maximum, bool rotate, double rotationSpeed, double offset)
        {
            if (!this.moving()) {
                return;
            }
            double dt = cast(double) (millis) / 1000.0;
            this.speed = Math.min(maximum, this.speed + acceleration * dt);
            int[] target = jarrayOf!(int[])(this.path.get(this.next));
            double dx = cast(double) (target[0]) - this.x;
            double dy = cast(double) (target[1]) - this.y;
            double remaining = Math.hypot(dx, dy);
            double travel = this.speed * dt;
            this.atNode = remaining <= travel;
            if (this.atNode) {
                this.x = cast(double) (target[0]);
                this.y = cast(double) (target[1]);
                this.next++;
                if (!this.moving()) {
                    this.speed = 0.0;
                }
            } else {
                this.x += dx * travel / remaining;
                this.y += dy * travel / remaining;
            }
            if (rotate) {
                double heading = Math.toDegrees(Math.atan2(dy, dx)) + offset;
                double angle = cast(double) (actor.gdObject.Angle());
                double turn = Math.IEEEremainder(heading - angle, 360);
                double maxTurn = rotationSpeed * dt;
                actor.gdObject.setAngle(jprim!(short)(Math.round(angle + Math.max(-maxTurn, Math.min(maxTurn, turn)))), actor);
            }
            actor.setPosition(jprim!(int)(Math.round(this.x)), jprim!(int)(Math.round(this.y)), actor.getZP());
            actor.updateGDObject(0);
        }
    }
}

