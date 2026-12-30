// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Native implementation of the supplied Absorbus event functions. 
::GDAbsorbus <- class(::JObject) {
    static jclassname = "GDAbsorbus";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";

    function initFields_GDAbsorbus() {
    }
    function staticGet_REFERENCE_DIAMETER() {
        if (!("GDAbsorbus.REFERENCE_DIAMETER" in ::jstatic)) {
            ::jstatic["GDAbsorbus.REFERENCE_DIAMETER"] <- 0.0;
            ::jstatic["GDAbsorbus.REFERENCE_DIAMETER"] <- ::jtofloat(124.0);
        }
        return ::jstatic["GDAbsorbus.REFERENCE_DIAMETER"];
    }
    function staticSet_REFERENCE_DIAMETER(value) {
        ::jstatic["GDAbsorbus.REFERENCE_DIAMETER"] <- value;
        return value;
    };
    

    function jinit_GDAbsorbus_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDAbsorbus();
        return this;
    }
    

    function selected_4(candidates, picked, slot, newest) {
        if ((((slot >= 0) && (slot < picked.len())) && ::jcall(candidates, "contains_1", picked[slot]))) {
            return picked[slot];
        }
        foreach (candidate in ::jforeach(picked)) {
            if (((candidate != null) && ::jcall(candidates, "contains_1", candidate))) {
                return candidate;
            }
        }
        return candidates.get_1((newest ? ::jint(candidates.size_0() - 1) : 0));
    }
    

    function execute_5(data, action, picked, sourceSlot, targetSlot) {
        local place = ::jcall(action, "equals_1", "Absorbus::PlaceImage");
        local remove = ::jcall(action, "equals_1", "Absorbus::RemoveWithImage");
        local sources = ::ArrayList().jinit_ArrayList_0();
        local targets = ::ArrayList().jinit_ArrayList_0();
        data.collect_2(data.p_1(1), sources);
        data.collect_2(data.p_1(((place || remove) ? 2 : 3)), targets);
        if ((::jcall(sources, "isEmpty_0") || ::jcall(targets, "isEmpty_0"))) {
            return false;
        }
        local first = ::GDAbsorbus.selected_4(sources, picked, sourceSlot, place);
        if (first.isDestroyed_0()) {
            return false;
        }
        if (remove) {
            local attached = false;
            foreach (image in ::jforeach(targets)) {
                if ((!image.isDestroyed_0() && data.state.attached_2(image, first))) {
                    image.setDestroyed_1(true);
                    attached = true;
                }
            }
            if (attached) {
                first.setDestroyed_1(true);
            }
            return attached;
        }
        local second = ::GDAbsorbus.selected_4(targets, picked, targetSlot, place);
        if (((second == first) || second.isDestroyed_0())) {
            return false;
        }
        if (place) {
            local scale = ::jtofloat(::jfdiv((::jtofloat(first.gdObject.width)).tofloat(), ::GDAbsorbus.staticGet_REFERENCE_DIAMETER()));
            second.gdObject.scaleX = scale;
            second.gdObject.scaleY = scale;
            second.setScalable_0();
            ::GDAbsorbus.center_3(second, first.gdObject.CenterX_0(), first.gdObject.CenterY_0());
            return true;
        }
        local physics = data.state.physics_0();
        if (!physics.ready_0()) {
            return false;
        }
        local dx = (::jint(second.gdObject.CenterX_0() - first.gdObject.CenterX_0())).tofloat();
        local dy = (::jint(second.gdObject.CenterY_0() - first.gdObject.CenterY_0())).tofloat();
        local vx = physics.velocity_2(first, true);
        local vy = physics.velocity_2(first, false);
        local otherX = physics.velocity_2(second, true);
        local otherY = physics.velocity_2(second, false);
        if (::jcall(action, "equals_1", "Absorbus::AreGoingNearer")) {
            return (((dx * ((vx - otherX))) + (dy * ((vy - otherY)))) > 0.0);
        }
        local diameter = (first.gdObject.width).tofloat();
        local other = (second.gdObject.width).tofloat();
        local reduced = ::Math.max_2(0, ((2 * ::Math.hypot_2(dx, dy)) - diameter));
        if (((reduced >= other) || (diameter <= 0.0))) {
            return false;
        }
        local original = (diameter * diameter);
        local transferred = ((other * other) - (reduced * reduced));
        local total = (original + transferred);
        ::GDAbsorbus.resize_3(physics, first, ::jint(::Math.round_1(::Math.sqrt_1(total))));
        ::GDAbsorbus.resize_3(physics, second, ::jint(::Math.round_1(reduced)));
        physics.velocity_3(first, (total != 0 ? (((vx * original) + (otherX * transferred))) / total : ::jfdiv((((vx * original) + (otherX * transferred))), total)), (total != 0 ? (((vy * original) + (otherY * transferred))) / total : ::jfdiv((((vy * original) + (otherY * transferred))), total)));
        return true;
    }
    

    function center_3(layer, x, y) {
        layer.setPosition_3(::jint(::jint(layer.getXP_0() + x) - layer.gdObject.CenterX_0()), ::jint(::jint(layer.getYP_0() + y) - layer.gdObject.CenterY_0()), layer.getZP_0());
        layer.updateGDObject_1(0);
    }
    

    function resize_3(physics, layer, size) {
        local anyType = layer.gdObject;
        local x = anyType.CenterX_0();
        local y = anyType.CenterY_0();
        anyType.scaleX = ::jtofloat(anyType.scaleX * ::jfdiv(::jtofloat(size), ::Math.max_2(1, anyType.width)));
        anyType.scaleY = ::jtofloat(anyType.scaleY * ::jfdiv(::jtofloat(size), ::Math.max_2(1, anyType.height)));
        anyType.updateSize_2(size, size);
        layer.updateSize_0();
        layer.setScalable_0();
        ::GDAbsorbus.center_3(layer, x, y);
        physics.resizeCircle_2(layer, size);
    }
}


