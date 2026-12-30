// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Picks are scoped by the generated condition/action IDs, including parent event picks. 
::GDInstanceSelection <- class(::JObject) {
    static jclassname = "GDInstanceSelection";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    members = null;

    function initFields_GDInstanceSelection() {
        this.members = ::IdentityHashMap().jinit_IdentityHashMap_0();
    }

    function jinit_GDInstanceSelection_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDInstanceSelection();
        return this;
    }
    

    function reset_0() {
        this.members.clear_0();
    }
    

    function include_1(layer) {
        this.members.put_2(layer, true);
    }
    

    function includes_1(layer) {
        return ::jcall(true, "equals_1", this.members.get_1(layer));
    }
    

    function consider_1(layer) {
        if (!this.members.containsKey_1(layer)) {
            this.members.put_2(layer, false);
        }
    }
    

    function restrict_1(layers) {
        for (local i = ::jint(layers.size_0() - 1); (i >= 0); i--) {
            local layer = layers.get_1(i);
            if (::jcall(false, "equals_1", this.members.get_1(layer))) {
                layers.remove_1(i);
            }
        }
    }
    

    function choose_2(layers, random) {
        local live = 0;
        foreach (layer in ::jforeach(layers)) {
            this.consider_1(layer);
            if (!layer.isDestroyed_0()) {
                live += (live != 2147483647 ? 1 : -4294967295);
            }
        }
        if ((live == 0)) {
            return false;
        }
        local index = random.nextInt_1(live);
        foreach (layer in ::jforeach(layers)) {
            if ((!layer.isDestroyed_0() && ((index-- == -2147483648 ? (index += 4294967296) - 4294967295 : index + 1) == 0))) {
                this.include_1(layer);
                return true;
            }
        }
        return false;
    }
    

    function facing_4(subjects, targets, tolerance, inverted) {
        local matched = false;
        if (!inverted) {
            foreach (layer in ::jforeach(targets)) {
                this.consider_1(layer);
            }
        }
        foreach (first in ::jforeach(subjects)) {
            this.consider_1(first);
            if (first.isDestroyed_0()) {
                continue;
            }
            local subject = first.gdObject;
            local x = ((subject.X_0()).tofloat() + ((subject.width).tofloat() * 0.5));
            local y = ((subject.Y_0()).tofloat() + ((subject.height).tofloat() * 0.5));
            local any = false;
            foreach (second in ::jforeach(targets)) {
                if (((first == second) || second.isDestroyed_0())) {
                    continue;
                }
                local target = second.gdObject;
                local dx = (((target.X_0()).tofloat() + ((target.width).tofloat() * 0.5)) - x);
                local dy = (((target.Y_0()).tofloat() + ((target.height).tofloat() * 0.5)) - y);
                local angle = ::Math.toDegrees_1(::Math.atan2_2(dy, dx));
                local delta = ::Math.IEEEremainder_2(((subject.Angle_0()).tofloat() - angle), 360.0);
                if ((::Math.abs_1(delta) <= (tolerance * 0.5))) {
                    any = true;
                    if (!inverted) {
                        this.include_1(second);
                    }
                }
            }
            if ((any != inverted)) {
                this.include_1(first);
                matched = true;
            }
        }
        return matched;
    }
}


