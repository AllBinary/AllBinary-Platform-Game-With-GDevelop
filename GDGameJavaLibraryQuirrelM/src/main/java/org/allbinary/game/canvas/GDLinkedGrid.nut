// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// LinkTools searches expand from the targets through the caller's eligible objects. 
::GDLinkedGrid <- class(::JObject) {
    static jclassname = "GDLinkedGrid";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";

    function initFields_GDLinkedGrid() {
    }
    function staticGet_DISTANCE() {
        if (!("GDLinkedGrid.DISTANCE" in ::jstatic)) {
            ::jstatic["GDLinkedGrid.DISTANCE"] <- null;
            ::jstatic["GDLinkedGrid.DISTANCE"] <- "__linkTools.weightSum";
        }
        return ::jstatic["GDLinkedGrid.DISTANCE"];
    }
    function staticSet_DISTANCE(value) {
        ::jstatic["GDLinkedGrid.DISTANCE"] <- value;
        return value;
    };
    

    function jinit_GDLinkedGrid_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDLinkedGrid();
        return this;
    }
    

    function enqueue_2(open, node) {
        local left = 0;
        local right = open.size_0();
        while ((left < right)) {
            local middle = ((::jint(left + right)) / 2);
            local current = open.get_1(middle);
            if (((current.cost < node.cost) || (((current.cost == node.cost) && (current.depth < node.depth))))) {
                right = middle;
            } else {
                left = ::jint(middle + 1);
            }
        }
        open.add_2(left, node);
    }
    

    function pathAction_2(data, operation) {
        data.collect_2(data.p_1(0), data.selection);
        local terrain = ::ArrayList().jinit_ArrayList_0();
        local destinations = ::ArrayList().jinit_ArrayList_0();
        if (::jcall(operation, "equals_1", "MoveTo")) {
            data.collect_2(data.p_1(2), terrain);
            data.collect_2(data.p_1(3), destinations);
        }
        local result = false;
        for (data.selected = 0; (data.selected < data.selection.size_0()); data.selected++) {
            local actor = data.selection.get_1(data.selected);
            if (actor.isDestroyed_0()) {
                continue;
            }
            if (::jcall(operation, "equals_1", "MoveTo")) {
                local motion = ::GDLinkedGrid_Motion().jinit_GDLinkedGrid_Motion_0();
                if (motion.route_5(data, actor, terrain, destinations, data.text_1(data.p_1(4)))) {
                    data.state.linkMotion.put_2(actor, motion);
                    result = true;
                } else {
                    data.state.linkMotion.remove_1(actor);
                }
                continue;
            }
            local motion = data.state.linkMotion.get_1(actor);
            if ((motion == null)) {
                continue;
            }
            if (::jcall(operation, "equals_1", "ForgetPath")) {
                data.state.linkMotion.remove_1(actor);
                result = true;
            } else if ((((::jcall(operation, "equals_1", "HasReachedNode") && motion.atNode) || (::jcall(operation, "equals_1", "HasReachedDestination") && motion.arrived_0())) || (::jcall(operation, "equals_1", "IsMoving") && motion.moving_0()))) {
                result = true;
            }
        }
        return result;
    }
    

    function reach_3(data, node, weighted) {
        local matches = data.state.picks_1(node);
        matches.reset_0();
        local candidates = ::ArrayList().jinit_ArrayList_0();
        data.collectScene_2(data.p_1(1), candidates);
        foreach (layer in ::jforeach(candidates)) {
            matches.consider_1(layer);
        }
        data.collect_2(data.p_1(1), candidates);
        local available = ::IdentityHashMap().jinit_IdentityHashMap_0();
        foreach (layer in ::jforeach(candidates)) {
            if (!layer.isDestroyed_0()) {
                available.put_2(layer, true);
            }
        }
        local targets = ::ArrayList().jinit_ArrayList_0();
        data.collect_2(data.p_1(2), targets);
        if ((::jcall(targets, "isEmpty_0") || ::jcall(available, "isEmpty_0"))) {
            return false;
        }
        local initial = (weighted ? data.text_1(data.p_1(3)) : "");
        local limit = data.n_1((weighted ? 4 : 3));
        local costClass = data.text_1(data.p_1((weighted ? 5 : 4)));
        local maxDepth = (weighted ? data.n_1(6) : ::Integer.staticGet_MAX_VALUE());
        local skipFirst = (weighted && ((::jcall("yes", "equalsIgnoreCase_1", data.p_1(7)) || ::jcall("true", "equalsIgnoreCase_1", data.p_1(7)))));
        local path = ("linktools_Cost." + costClass);
        local open = ::ArrayList().jinit_ArrayList_0();
        foreach (target in ::jforeach(targets)) {
            if (target.isDestroyed_0()) {
                continue;
            }
            local start = (::jcall(initial, "isEmpty_0") ? 0 : data.numericVariable_2(target.gdObject, initial));
            data.variables.set_3(target.gdObject, ::GDLinkedGrid.staticGet_DISTANCE(), start);
            ::GDLinkedGrid.enqueue_2(open, ::GDLinkedGrid_Node().jinit_GDLinkedGrid_Node_3(target, start, 0));
        }
        local found = false;
        while (!::jcall(open, "isEmpty_0")) {
            local current = open.remove_1(::jint(open.size_0() - 1));
            if ((current.depth >= maxDepth)) {
                continue;
            }
            local links = current.layer.linkedGDGameLayerList;
            for (local i = 0; (i < links.size_0()); i++) {
                local next = links.get_1(i);
                if (!available.containsKey_1(next)) {
                    continue;
                }
                if ((!::jcall(costClass, "isEmpty_0") && !data.variables.has_2(next.gdObject, path))) {
                    continue;
                }
                local terrain = (::jcall(costClass, "isEmpty_0") ? 1 : data.numericVariable_2(next.gdObject, path));
                local cost = (((terrain == 0.0) || weighted) ? terrain : 1);
                if (((current.cost + cost) > limit)) {
                    continue;
                }
                local sum = ((skipFirst && (current.depth == 0)) ? current.cost : (current.cost + cost));
                available.remove_1(next);
                matches.include_1(next);
                found = true;
                data.variables.set_3(next.gdObject, ::GDLinkedGrid.staticGet_DISTANCE(), sum);
                ::GDLinkedGrid.enqueue_2(open, ::GDLinkedGrid_Node().jinit_GDLinkedGrid_Node_3(next, sum, (current.depth + 1)));
            }
        }
        return found;
    }
    

    function snap_1(data) {
        local width = data.n_1(2);
        local height = data.n_1(3);
        if (!(((width > 0.0) && (height > 0.0)))) {
            return false;
        }
        local offsetX = data.n_1(4);
        local offsetY = data.n_1(5);
        data.collect_2(data.p_1(1), data.selection);
        foreach (layer in ::jforeach(data.selection)) {
            if (layer.isDestroyed_0()) {
                continue;
            }
            local x = (width != 0 ? (((layer.gdObject.X_0()).tofloat() - offsetX)) / width : ::jfdiv((((layer.gdObject.X_0()).tofloat() - offsetX)), width));
            local y = (height != 0 ? (((layer.gdObject.Y_0()).tofloat() - offsetY)) / height : ::jfdiv((((layer.gdObject.Y_0()).tofloat() - offsetY)), height));
            local col = ::Math.round_1((2.0 * x));
            local row = ::Math.round_1((2.0 * y));
            if (((((col + row)) % 2) != 0)) {
                local dx = (x - ((col).tofloat() * 0.5));
                local dy = (y - ((row).tofloat() * 0.5));
                if ((::Math.abs_1(dx) > ::Math.abs_1(dy))) {
                    col = (col + ((dx > 0.0) ? 1 : ::jint(-1)));
                } else {
                    row = (row + ((dy > 0.0) ? 1 : ::jint(-1)));
                }
            }
            layer.setPosition_3(::jint(::Math.round_1((offsetX + (((col).tofloat() * 0.5) * width)))), ::jint(::Math.round_1((offsetY + (((row).tofloat() * 0.5) * height)))), layer.getZP_0());
            layer.updateGDObject_1(0);
        }
        return true;
    }
    

    function linkIsometric_1(data) {
        local width = data.n_1(3);
        local height = data.n_1(4);
        if (!(((width > 0.0) && (height > 0.0)))) {
            return false;
        }
        local diagonal = (::jcall("yes", "equalsIgnoreCase_1", data.p_1(5)) || ::jcall("true", "equalsIgnoreCase_1", data.p_1(5)));
        local neighbors = ::ArrayList().jinit_ArrayList_0();
        data.collect_2(data.p_1(1), data.selection);
        data.collect_2(data.p_1(2), neighbors);
        foreach (source in ::jforeach(data.selection)) {
            if (source.isDestroyed_0()) {
                continue;
            }
            foreach (neighbor in ::jforeach(neighbors)) {
                if (((source == neighbor) || neighbor.isDestroyed_0())) {
                    continue;
                }
                local x = ::Math.abs_1(::jint(source.gdObject.X_0() - neighbor.gdObject.X_0()));
                local y = ::Math.abs_1(::jint(source.gdObject.Y_0() - neighbor.gdObject.Y_0()));
                if ((::GDLinkedGrid.inCell_4((x - (width * 0.5)), (y - (height * 0.5)), width, height) || ((diagonal && ((::GDLinkedGrid.inCell_4((x - width), y, width, height) || ::GDLinkedGrid.inCell_4(x, (y - height), width, height))))))) {
                    ::GDInstruction.link_2(source, neighbor);
                }
            }
        }
        return true;
    }
    

    function inCell_4(x, y, width, height) {
        return (((width != 0 ? ::Math.abs_1(x) / width : ::jfdiv(::Math.abs_1(x), width)) + (height != 0 ? ::Math.abs_1(y) / height : ::jfdiv(::Math.abs_1(y), height))) < 0.5);
    }
}

::GDLinkedGrid_Node <- class(::JObject) {
    static jclassname = "GDLinkedGrid_Node";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    layer = null;
    cost = 0.0;
    depth = 0;

    function initFields_GDLinkedGrid_Node() {
            ;
            ;
            ;
    }
        

        function jinit_GDLinkedGrid_Node_3(layer, cost, depth) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDLinkedGrid_Node();
            this.layer = layer;
            this.cost = cost;
            this.depth = depth;
            return this;
        }
}

::GDLinkedGrid_Motion <- class(::JObject) {
    static jclassname = "GDLinkedGrid_Motion";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    path = null;
    next = 0;
    x = 0.0;
    y = 0.0;
    speed = 0.0;
    atNode = false;

    function initFields_GDLinkedGrid_Motion() {
            this.path = ::ArrayList().jinit_ArrayList_0();
            ;
            ;
            ;
            ;
            ;
    }

    function jinit_GDLinkedGrid_Motion_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDLinkedGrid_Motion();
        return this;
    }
        

        function moving_0() {
            return (this.next < this.path.size_0());
        }
        

        function arrived_0() {
            return (this.atNode && !this.moving_0());
        }
        

        function route_5(data, actor, terrain, destinations, costClass) {
            this.path.clear_0();
            this.next = 0;
            this.atNode = false;
            this.speed = 0.0;
            this.x = (actor.gdObject.X_0()).tofloat();
            this.y = (actor.gdObject.Y_0()).tofloat();
            local toward = ::IdentityHashMap().jinit_IdentityHashMap_0();
            local available = ::IdentityHashMap().jinit_IdentityHashMap_0();
            foreach (cell in ::jforeach(terrain)) {
                if (!cell.isDestroyed_0()) {
                    available.put_2(cell, true);
                }
            }
            local open = ::ArrayList().jinit_ArrayList_0();
            foreach (destination in ::jforeach(destinations)) {
                if (!destination.isDestroyed_0()) {
                    open.add_1(::GDLinkedGrid_Node().jinit_GDLinkedGrid_Node_3(destination, 0, 0));
                    available.remove_1(destination);
                }
            }
            local field = ("linktools_Cost." + costClass);
            while ((!::jcall(open, "isEmpty_0") && !toward.containsKey_1(actor))) {
                local current = open.remove_1(::jint(open.size_0() - 1));
                local linked = current.layer.linkedGDGameLayerList;
                for (local i = 0; (i < linked.size_0()); i++) {
                    local adjacent = linked.get_1(i);
                    if ((adjacent == actor)) {
                        toward.put_2(actor, current.layer);
                        break;
                    }
                    if ((available.remove_1(adjacent) == null)) {
                        continue;
                    }
                    if ((!::jcall(costClass, "isEmpty_0") && !data.variables.has_2(adjacent.gdObject, field))) {
                        continue;
                    }
                    local weight = (::jcall(costClass, "isEmpty_0") ? 1 : data.numericVariable_2(adjacent.gdObject, field));
                    toward.put_2(adjacent, current.layer);
                    ::GDLinkedGrid.enqueue_2(open, ::GDLinkedGrid_Node().jinit_GDLinkedGrid_Node_3(adjacent, (current.cost + weight), (current.depth + 1)));
                }
            }
            local step = actor;
            while (toward.containsKey_1(step)) {
                local destination = toward.get_1(step);
                if (((destination.gdObject.X_0() != step.gdObject.X_0()) || (destination.gdObject.Y_0() != step.gdObject.Y_0()))) {
                    this.path.add_1([destination.gdObject.X_0(), destination.gdObject.Y_0()]);
                }
                step = destination;
            }
            return this.moving_0();
        }
        

        function step_7(actor, millis, acceleration, maximum, rotate, rotationSpeed, offset) {
            if (!this.moving_0()) {
                return;
            }
            local dt = (((millis).tofloat()).tofloat() / 1000.0);
            this.speed = ::Math.min_2(maximum, (this.speed + (acceleration * dt)));
            local target = this.path.get_1(this.next);
            local dx = ((target[0]).tofloat() - this.x);
            local dy = ((target[1]).tofloat() - this.y);
            local remaining = ::Math.hypot_2(dx, dy);
            local travel = (this.speed * dt);
            this.atNode = (remaining <= travel);
            if (this.atNode) {
                this.x = (target[0]).tofloat();
                this.y = (target[1]).tofloat();
                this.next += (this.next != 2147483647 ? 1 : -4294967295);
                if (!this.moving_0()) {
                    this.speed = 0.0;
                }
            } else {
                this.x = (this.x + (remaining != 0 ? (dx * travel) / remaining : ::jfdiv((dx * travel), remaining)));
                this.y = (this.y + (remaining != 0 ? (dy * travel) / remaining : ::jfdiv((dy * travel), remaining)));
            }
            if (rotate) {
                local heading = (::Math.toDegrees_1(::Math.atan2_2(dy, dx)) + offset);
                local angle = (actor.gdObject.Angle_0()).tofloat();
                local turn = ::Math.IEEEremainder_2((heading - angle), 360);
                local maxTurn = (rotationSpeed * dt);
                actor.gdObject.setAngle_2(::jshort(::Math.round_1((angle + ::Math.max_2(-maxTurn, ::Math.min_2(maxTurn, turn))))), actor);
            }
            actor.setPosition_3(::jint(::Math.round_1(this.x)), ::jint(::Math.round_1(this.y)), actor.getZP_0());
            actor.updateGDObject_1(0);
        }
}


