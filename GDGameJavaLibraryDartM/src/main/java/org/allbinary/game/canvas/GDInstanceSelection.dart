// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/IdentityHashMap.dart';
import 'package:allbinary/java/util/Random.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';

// Picks are scoped by the generated condition/action IDs, including parent event picks. 
class GDInstanceSelection {
    late IdentityHashMap members;

    // Java field initializers run after the base constructor
    void initFieldsGDInstanceSelection() {
    this.members = IdentityHashMap();
    }

    GDInstanceSelection() {
        this.initFieldsGDInstanceSelection();
    }
    

    void reset() {
        this.members.clear();
    }
    

    void include(dynamic layer) {
        this.members.put(layer, true);
    }
    

    bool includes(GDGameLayer layer) {
        return JBox.equals(true, this.members.get(layer));
    }
    

    void consider(GDGameLayer layer) {
        if (!this.members.containsKey(layer)) {
            this.members.put(layer, false);
        }
    }
    

    void restrict(ArrayList layers) {
        for (int i = layers.size() - 1; i >= 0; i--) {
            final GDGameLayer layer = layers.get(i);
            if (JBox.equals(false, this.members.get(layer))) {
                layers.removeIndex(i);
            }
        }
    }
    

    bool choose(ArrayList layers, Random random) {
        int live = 0;
        for (GDGameLayer layer in jiterate<GDGameLayer>(layers)) {
            this.consider(layer);
            if (!layer.isDestroyed()) {
                live = jint(live + 1);
            }
        }
        if (live == 0) {
            return false;
        }
        int index = random.nextInt(live);
        for (GDGameLayer layer in jiterate<GDGameLayer>(layers)) {
            if (!layer.isDestroyed() && jold(index, index = jint(index - 1)) == 0) {
                this.include(layer);
                return true;
            }
        }
        return false;
    }
    

    bool facing(ArrayList subjects, ArrayList targets, double tolerance, bool inverted) {
        bool matched = false;
        if (!inverted) {
            for (GDGameLayer layer in jiterate<GDGameLayer>(targets)) {
                this.consider(layer);
            }
        }
        for (GDGameLayer first in jiterate<GDGameLayer>(subjects)) {
            this.consider(first);
            if (first.isDestroyed()) {
                continue;
            }
            final GDObject subject = first.gdObject;
            final double x = (subject.X()).toDouble() + (subject.width).toDouble() * 0.5;
            final double y = (subject.Y()).toDouble() + (subject.height).toDouble() * 0.5;
            bool any = false;
            for (GDGameLayer second in jiterate<GDGameLayer>(targets)) {
                if (identical(first, second) || second.isDestroyed()) {
                    continue;
                }
                final GDObject target = second.gdObject;
                final double dx = (target.X()).toDouble() + (target.width).toDouble() * 0.5 - x;
                final double dy = (target.Y()).toDouble() + (target.height).toDouble() * 0.5 - y;
                final double angle = JMath.toDegrees(JMath.atan2(dy, dx));
                final double delta = JMath.IEEEremainder((subject.Angle_Method()).toDouble() - angle, 360.0);
                if ((delta).abs() <= tolerance * 0.5) {
                    any = true;
                    if (!inverted) {
                        this.include(second);
                    }
                }
            }
            if (any != inverted) {
                this.include(first);
                matched = true;
            }
        }
        return matched;
    }
}

