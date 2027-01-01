// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// LinkTools searches expand from the targets through the caller's eligible objects. 
class GDLinkedGrid : JObjectBase
{
    

    GDLinkedGrid@ jinit_GDLinkedGrid()
    {
        return this;
    }
}

namespace GDLinkedGrid
{
    const string DISTANCE = "__linkTools.weightSum";
    

    void enqueue(ArrayList@ open, GDLinkedGrid_Node@ node)
    {
        int left = 0;
        int right = open.size();
        while (left < right) {
            int middle = (left + right) / 2;
            GDLinkedGrid_Node@ current = cast<GDLinkedGrid_Node>(open.get(middle));
            if (current.cost < node.cost || (current.cost == node.cost && current.depth < node.depth)) {
                right = middle;
            } else {
                left = middle + 1;
            }
        }
        open.add(left, node);
    }
    

    bool pathAction(GDInstruction@ data, string operation)
    {
        auto jo3 = data.p(0); data.collect(jo3, data.selection);
        ArrayList@ terrain = ArrayList().jinit_ArrayList();
        ArrayList@ destinations = ArrayList().jinit_ArrayList();
        if ((operation == "MoveTo")) {
            data.collect(data.p(2), terrain);
            data.collect(data.p(3), destinations);
        }
        bool result = false;
        for (data.selected = 0; data.selected < data.selection.size(); data.selected++) {
            GDGameLayer@ actor = cast<GDGameLayer>(data.selection.get(data.selected));
            if (actor.isDestroyed()) {
                continue;
            }
            if ((operation == "MoveTo")) {
                GDLinkedGrid_Motion@ motion = GDLinkedGrid_Motion().jinit_GDLinkedGrid_Motion();
                if (motion.route(data, actor, terrain, destinations, data.text(data.p(4)))) {
                    data.state.linkMotion.put(actor, motion);
                    result = true;
                } else {
                    data.state.linkMotion.remove(actor);
                }
                continue;
            }
            GDLinkedGrid_Motion@ motion = cast<GDLinkedGrid_Motion>(data.state.linkMotion.get(actor));
            if (motion is null) {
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
    

    bool reach(GDInstruction@ data, int node, bool weighted)
    {
        GDInstanceSelection@ matches = data.state.picks(node);
        matches.reset();
        ArrayList@ candidates = ArrayList().jinit_ArrayList();
        data.collectScene(data.p(1), candidates);
        { Iterator@ jeach2 = candidates.iterator(); while (jeach2.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach2.next());
            matches.consider(layer);
        } }
        data.collect(data.p(1), candidates);
        IdentityHashMap@ available = IdentityHashMap().jinit_IdentityHashMap();
        { Iterator@ jeach3 = candidates.iterator(); while (jeach3.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach3.next());
            if (!layer.isDestroyed()) {
                available.put(layer, Boolean::TRUE);
            }
        } }
        ArrayList@ targets = ArrayList().jinit_ArrayList();
        data.collect(data.p(2), targets);
        if (targets.isEmpty() || available.isEmpty()) {
            return false;
        }
        string initial = (weighted ? data.text(data.p(3)) : "");
        double limit = data.n((weighted ? 4 : 3));
        string costClass = data.text(data.p((weighted ? 5 : 4)));
        double maxDepth = (weighted ? data.n(6) : Integer::MAX_VALUE);
        bool skipFirst = weighted && (String::equalsIgnoreCase("yes", data.p(7)) || String::equalsIgnoreCase("true", data.p(7)));
        string path = "linktools_Cost." + costClass;
        ArrayList@ open = ArrayList().jinit_ArrayList();
        { Iterator@ jeach4 = targets.iterator(); while (jeach4.hasNext()) {
            GDGameLayer@ target = cast<GDGameLayer>(jeach4.next());
            if (target.isDestroyed()) {
                continue;
            }
            double start = (initial.isEmpty() ? 0 : data.numericVariable(target.gdObject, initial));
            data.variables.set(target.gdObject, GDLinkedGrid::DISTANCE, Double::valueOf(start));
            GDLinkedGrid::enqueue(open, GDLinkedGrid_Node().jinit_GDLinkedGrid_Node(target, start, 0));
        } }
        bool found = false;
        while (!open.isEmpty()) {
            GDLinkedGrid_Node@ current = cast<GDLinkedGrid_Node>(open.remove(open.size() - 1));
            if (maxDepth <= current.depth) {
                continue;
            }
            BasicArrayList@ links = current.layer.linkedGDGameLayerList;
            for (int i = 0; i < links.size(); i++) {
                GDGameLayer@ next = cast<GDGameLayer>(links.get(i));
                if (!available.containsKey(next)) {
                    continue;
                }
                if (!costClass.isEmpty() && !data.variables.has(next.gdObject, path)) {
                    continue;
                }
                double terrain = (costClass.isEmpty() ? 1 : data.numericVariable(next.gdObject, path));
                double cost = (terrain == 0.0 || weighted ? terrain : 1);
                if (limit < current.cost + cost) {
                    continue;
                }
                double sum = (skipFirst && current.depth == 0 ? current.cost : current.cost + cost);
                available.remove(next);
                matches.include(next);
                found = true;
                data.variables.set(next.gdObject, GDLinkedGrid::DISTANCE, Double::valueOf(sum));
                GDLinkedGrid::enqueue(open, GDLinkedGrid_Node().jinit_GDLinkedGrid_Node(next, sum, current.depth + 1));
            }
        }
        return found;
    }
    

    bool snap(GDInstruction@ data)
    {
        double width = data.n(2);
        double height = data.n(3);
        if (!(0.0 < width && 0.0 < height)) {
            return false;
        }
        double offsetX = data.n(4);
        double offsetY = data.n(5);
        auto jo4 = data.p(1); data.collect(jo4, data.selection);
        { Iterator@ jeach5 = data.selection.iterator(); while (jeach5.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach5.next());
            if (layer.isDestroyed()) {
                continue;
            }
            double x = (width == 0 ? jdiv(width, (double(layer.gdObject.X()) - offsetX)) : (double(layer.gdObject.X()) - offsetX) / width);
            double y = (height == 0 ? jdiv(height, (double(layer.gdObject.Y()) - offsetY)) : (double(layer.gdObject.Y()) - offsetY) / height);
            int64 col = Math::round(2.0 * x);
            int64 row = Math::round(2.0 * y);
            if ((col + row) % 2 != 0) {
                double dx = x - double(col) * 0.5;
                double dy = y - double(row) * 0.5;
                if (Math::abs(dx) > Math::abs(dy)) {
                    col += int64((0.0 < dx ? 1 : -1));
                } else {
                    row += int64((0.0 < dy ? 1 : -1));
                }
            }
            auto jo5 = int(Math::round(offsetX + double(col) * 0.5 * width)); auto jo6 = int(Math::round(offsetY + double(row) * 0.5 * height)); layer.setPosition(jo5, jo6, layer.getZP());
            layer.updateGDObject(0);
        } }
        return true;
    }
    

    bool linkIsometric(GDInstruction@ data)
    {
        double width = data.n(3);
        double height = data.n(4);
        if (!(0.0 < width && 0.0 < height)) {
            return false;
        }
        bool diagonal = String::equalsIgnoreCase("yes", data.p(5)) || String::equalsIgnoreCase("true", data.p(5));
        ArrayList@ neighbors = ArrayList().jinit_ArrayList();
        auto jo7 = data.p(1); data.collect(jo7, data.selection);
        data.collect(data.p(2), neighbors);
        { Iterator@ jeach6 = data.selection.iterator(); while (jeach6.hasNext()) {
            GDGameLayer@ source = cast<GDGameLayer>(jeach6.next());
            if (source.isDestroyed()) {
                continue;
            }
            { Iterator@ jeach7 = neighbors.iterator(); while (jeach7.hasNext()) {
                GDGameLayer@ neighbor = cast<GDGameLayer>(jeach7.next());
                if (source is neighbor || neighbor.isDestroyed()) {
                    continue;
                }
                double x = Math::abs(source.gdObject.X() - neighbor.gdObject.X());
                double y = Math::abs(source.gdObject.Y() - neighbor.gdObject.Y());
                if (GDLinkedGrid::inCell(x - width * 0.5, y - height * 0.5, width, height) || (diagonal && (GDLinkedGrid::inCell(x - width, y, width, height) || GDLinkedGrid::inCell(x, y - height, width, height)))) {
                    GDInstruction::link(source, neighbor);
                }
            } }
        } }
        return true;
    }
    

    bool inCell(double x, double y, double width, double height)
    {
        return (width == 0 ? jdiv(width, Math::abs(x)) : Math::abs(x) / width) + (height == 0 ? jdiv(height, Math::abs(y)) : Math::abs(y) / height) < 0.5;
    }
}

class GDLinkedGrid_Node : JObjectBase
{
    GDGameLayer@ layer;
    double cost;
    int depth;
        

        GDLinkedGrid_Node@ jinit_GDLinkedGrid_Node(GDGameLayer@ layer, double cost, int depth)
        {
            @this.layer = layer;
            this.cost = cost;
            this.depth = depth;
            return this;
        }
}

class GDLinkedGrid_Motion : JObjectBase
{
    ArrayList@ path_Motion;
    int next_Motion;
    double x_Motion;
    double y_Motion;
    double speed_Motion;
    bool atNode;

    // Java field initializers run after the super constructor
    void jfields_GDLinkedGrid_Motion()
    {
        @this.path_Motion = ArrayList().jinit_ArrayList();
        
        
        
        
        
    }

    GDLinkedGrid_Motion@ jinit_GDLinkedGrid_Motion()
    {
        this.jfields_GDLinkedGrid_Motion();
        return this;
    }
        

        bool moving()
        {
            return this.next_Motion < this.path_Motion.size();
        }
        

        bool arrived()
        {
            return this.atNode && !this.moving();
        }
        

        bool route(GDInstruction@ data, GDGameLayer@ actor, ArrayList@ terrain, ArrayList@ destinations, string costClass)
        {
            this.path_Motion.clear();
            this.next_Motion = 0;
            this.atNode = false;
            this.speed_Motion = 0.0;
            this.x_Motion = double(actor.gdObject.X());
            this.y_Motion = double(actor.gdObject.Y());
            IdentityHashMap@ toward = IdentityHashMap().jinit_IdentityHashMap();
            IdentityHashMap@ available = IdentityHashMap().jinit_IdentityHashMap();
            { Iterator@ jeach0 = terrain.iterator(); while (jeach0.hasNext()) {
                GDGameLayer@ cell = cast<GDGameLayer>(jeach0.next());
                if (!cell.isDestroyed()) {
                    available.put(cell, Boolean::TRUE);
                }
            } }
            ArrayList@ open = ArrayList().jinit_ArrayList();
            { Iterator@ jeach1 = destinations.iterator(); while (jeach1.hasNext()) {
                GDGameLayer@ destination = cast<GDGameLayer>(jeach1.next());
                if (!destination.isDestroyed()) {
                    open.add(GDLinkedGrid_Node().jinit_GDLinkedGrid_Node(destination, 0, 0));
                    available.remove(destination);
                }
            } }
            string field = "linktools_Cost." + costClass;
            while (!open.isEmpty() && !toward.containsKey(actor)) {
                GDLinkedGrid_Node@ current = cast<GDLinkedGrid_Node>(open.remove(open.size() - 1));
                BasicArrayList@ linked = current.layer.linkedGDGameLayerList;
                for (int i = 0; i < linked.size(); i++) {
                    GDGameLayer@ adjacent = cast<GDGameLayer>(linked.get(i));
                    if (adjacent is actor) {
                        toward.put(actor, current.layer);
                        break;
                    }
                    if ((cast<JBoolean>(available.remove(adjacent))) is null) {
                        continue;
                    }
                    if (!costClass.isEmpty() && !data.variables.has(adjacent.gdObject, field)) {
                        continue;
                    }
                    double weight = (costClass.isEmpty() ? 1 : data.numericVariable(adjacent.gdObject, field));
                    toward.put(adjacent, current.layer);
                    GDLinkedGrid::enqueue(open, GDLinkedGrid_Node().jinit_GDLinkedGrid_Node(adjacent, current.cost + weight, current.depth + 1));
                }
            }
            GDGameLayer@ step = actor;
            while (toward.containsKey(step)) {
                GDGameLayer@ destination = cast<GDGameLayer>(toward.get(step));
                if (destination.gdObject.X() != step.gdObject.X() || destination.gdObject.Y() != step.gdObject.Y()) {
                    this.path_Motion.add(jbox(array<int> = {destination.gdObject.X(), destination.gdObject.Y()}));
                }
                @step = destination;
            }
            return this.moving();
        }
        

        void step(GDGameLayer@ actor, int64 millis, double acceleration, double maximum, bool rotate, double rotationSpeed, double offset)
        {
            if (!this.moving()) {
                return;
            }
            double dt = double(millis) / 1000.0;
            this.speed_Motion = Math::min(maximum, this.speed_Motion + acceleration * dt);
            int[]@ target = jarrayOf_Int(this.path_Motion.get(this.next_Motion));
            double dx = double(target[0]) - this.x_Motion;
            double dy = double(target[1]) - this.y_Motion;
            double remaining = Math::hypot(dx, dy);
            double travel = this.speed_Motion * dt;
            this.atNode = remaining <= travel;
            if (this.atNode) {
                this.x_Motion = double(target[0]);
                this.y_Motion = double(target[1]);
                this.next_Motion++;
                if (!this.moving()) {
                    this.speed_Motion = 0.0;
                }
            } else {
                this.x_Motion += (remaining == 0 ? jdiv(remaining, dx * travel) : dx * travel / remaining);
                this.y_Motion += (remaining == 0 ? jdiv(remaining, dy * travel) : dy * travel / remaining);
            }
            if (rotate) {
                double heading = Math::toDegrees(Math::atan2(dy, dx)) + offset;
                double angle = double(actor.gdObject.Angle());
                double turn = Math::IEEEremainder(heading - angle, 360);
                double maxTurn = rotationSpeed * dt;
                actor.gdObject.setAngle(int16(Math::round(angle + Math::max(-maxTurn, Math::min(maxTurn, turn)))), actor);
            }
            auto jo1 = int(Math::round(this.x_Motion)); auto jo2 = int(Math::round(this.y_Motion)); actor.setPosition(jo1, jo2, actor.getZP());
            actor.updateGDObject(0);
        }
}

