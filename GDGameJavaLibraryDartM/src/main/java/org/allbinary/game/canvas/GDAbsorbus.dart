// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDPhysicsWorld.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstruction.dart';

// Native implementation of the supplied Absorbus event functions. 
class GDAbsorbus {
    static const double REFERENCE_DIAMETER = 124.0;
    

    GDAbsorbus() {
    }
    

    static dynamic selected(ArrayList candidates, dynamic picked, int slot, bool newest) {
        if (slot >= 0 && slot < picked.length && candidates.contains((picked[slot] as dynamic))) {
            return (picked[slot] as dynamic);
        }
        for (GDGameLayer candidate in jiterate<GDGameLayer>(picked)) {
            if (candidate != null && candidates.contains(candidate)) {
                return candidate;
            }
        }
        return candidates.get((newest ? candidates.size() - 1 : 0));
    }
    

    static bool execute(GDInstruction data, String action, dynamic picked, int sourceSlot, int targetSlot) {
        final bool place = (action == "Absorbus::PlaceImage");
        final bool remove = (action == "Absorbus::RemoveWithImage");
        final ArrayList sources = ArrayList();
        final ArrayList targets = ArrayList();
        data.collect(data.p(1), sources);
        data.collect(data.p((place || remove ? 2 : 3)), targets);
        if (sources.isEmpty() || targets.isEmpty()) {
            return false;
        }
        final GDGameLayer first = GDAbsorbus.selected(sources, picked, sourceSlot, place);
        if (first.isDestroyed()) {
            return false;
        }
        if (remove) {
            bool attached = false;
            for (GDGameLayer image in jiterate<GDGameLayer>(targets)) {
                if (!image.isDestroyed() && data.state.attached(image, first)) {
                    image.setDestroyed(true);
                    attached = true;
                }
            }
            if (attached) {
                first.setDestroyed(true);
            }
            return attached;
        }
        final GDGameLayer second = GDAbsorbus.selected(targets, picked, targetSlot, place);
        if (identical(second, first) || second.isDestroyed()) {
            return false;
        }
        if (place) {
            final double scale = jfloat(jfloat((first.gdObject.width).toDouble()) / GDAbsorbus.REFERENCE_DIAMETER);
            second.gdObject.scaleX = scale;
            second.gdObject.scaleY = scale;
            second.setScalable();
            GDAbsorbus.center(second, first.gdObject.CenterX(), first.gdObject.CenterY());
            return true;
        }
        final GDPhysicsWorld physics = data.state.physics();
        if (!physics.ready()) {
            return false;
        }
        final double dx = (jint(second.gdObject.CenterX() - (first.gdObject.CenterX() as int))).toDouble();
        final double dy = (jint(second.gdObject.CenterY() - (first.gdObject.CenterY() as int))).toDouble();
        final double vx = physics.velocity(first, true);
        final double vy = physics.velocity(first, false);
        final double otherX = physics.velocity(second, true);
        final double otherY = physics.velocity(second, false);
        if ((action == "Absorbus::AreGoingNearer")) {
            return dx * (vx - otherX) + dy * (vy - otherY) > 0.0;
        }
        final double diameter = (first.gdObject.width).toDouble();
        final double other = (second.gdObject.width).toDouble();
        final double reduced = JMath.maxDouble(0.0, 2.0 * JMath.hypot(dx, dy) - diameter);
        if (reduced >= other || diameter <= 0.0) {
            return false;
        }
        final double original = diameter * diameter;
        final double transferred = other * other - reduced * reduced;
        final double total = original + transferred;
        GDAbsorbus.resize(physics, first, jint(JMath.round(JMath.sqrt(total))));
        GDAbsorbus.resize(physics, second, jint(JMath.round(reduced)));
        physics.velocity(first, (vx * original + otherX * transferred) / total, (vy * original + otherY * transferred) / total);
        return true;
    }
    

    static void center(GDGameLayer layer, int x, int y) {
        layer.setPosition(jint(layer.getXP() + x - (layer.gdObject.CenterX() as int)), jint(layer.getYP() + y - (layer.gdObject.CenterY() as int)), layer.getZP());
        layer.updateGDObject(0);
    }
    

    static void resize(GDPhysicsWorld physics, GDGameLayer layer, int size) {
        final GDObject anyType = layer.gdObject;
        final int x = anyType.CenterX();
        final int y = anyType.CenterY();
        anyType.scaleX = jfloat(anyType.scaleX * jfloat(jfloat((size).toDouble()) / jfloat((JMath.maxInt(1, anyType.width)).toDouble())));
        anyType.scaleY = jfloat(anyType.scaleY * jfloat(jfloat((size).toDouble()) / jfloat((JMath.maxInt(1, anyType.height)).toDouble())));
        anyType.updateSize(size, size);
        layer.updateSize();
        layer.setScalable();
        GDAbsorbus.center(layer, x, y);
        physics.resizeCircle(layer, size);
    }
}

