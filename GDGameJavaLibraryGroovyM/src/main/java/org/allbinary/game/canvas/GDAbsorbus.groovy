/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

/** Native implementation of the supplied Absorbus event functions. */
@groovy.transform.CompileStatic
final class GDAbsorbus {
    // PlaceImage divides the body's diameter by the reference orb artwork diameter.
    private static final float REFERENCE_DIAMETER = 124f;

    private GDAbsorbus() {
    }

    private static GDGameLayer selected(final ArrayList<GDGameLayer> candidates, final GDGameLayer[] picked, final int slot, final boolean newest) {
        if (slot >= 0 && slot < picked.length && candidates.contains(picked[slot])) {
            return picked[slot];
        }
        for (final GDGameLayer candidate : picked) {
            if (candidate != null && candidates.contains(candidate)) {
                return candidate;
            }
        }
        return candidates.get(newest ? candidates.size() - 1 : 0);
    }

    @groovy.transform.PackageScope static boolean execute(final GDInstruction data, final String action, final GDGameLayer[] picked, final int sourceSlot, final int targetSlot) throws Exception {
        final boolean place = action.equals('Absorbus::PlaceImage');
        final boolean remove = action.equals('Absorbus::RemoveWithImage');
        final ArrayList<GDGameLayer> sources = new ArrayList<>();
        final ArrayList<GDGameLayer> targets = new ArrayList<>();
        data.collect(data.p(1), sources);
        data.collect(data.p(place || remove ? 2 : 3), targets);
        if (sources.isEmpty() || targets.isEmpty()) {
            return false;
        }
        final GDGameLayer first = GDAbsorbus.selected(sources, picked, sourceSlot, place);
        if (first.isDestroyed()) {
            return false;
        }
        if (remove) {
            boolean attached = false;
            for (final GDGameLayer image : targets) {
                if (!image.isDestroyed() && data.@state.attached(image, first)) {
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
        if (second === first || second.isDestroyed()) {
            return false;
        }
        if (place) {
            final float scale = ((float) (first.@gdObject.@width / GDAbsorbus.REFERENCE_DIAMETER));
            second.@gdObject.@scaleX = scale;
            second.@gdObject.@scaleY = scale;
            second.setScalable();
            GDAbsorbus.center(second, first.@gdObject.CenterX(), first.@gdObject.CenterY());
            return true;
        }
        final GDPhysicsWorld physics = data.@state.physics();
        if (!physics.ready()) {
            return false;
        }
        final double dx = second.@gdObject.CenterX() - first.@gdObject.CenterX();
        final double dy = second.@gdObject.CenterY() - first.@gdObject.CenterY();
        final double vx = physics.velocity(first, true);
        final double vy = physics.velocity(first, false);
        final double otherX = physics.velocity(second, true);
        final double otherY = physics.velocity(second, false);
        if (action.equals('Absorbus::AreGoingNearer')) {
            return dx * (vx - otherX) + dy * (vy - otherY) > 0;
        }
        final double diameter = first.@gdObject.@width;
        final double other = second.@gdObject.@width;
        final double reduced = Math.max(0, 2 * Math.hypot(dx, dy) - diameter);
        if (reduced >= other || diameter <= 0) {
            return false;
        }
        final double original = diameter * diameter;
        final double transferred = other * other - reduced * reduced;
        final double total = original + transferred;
        GDAbsorbus.resize(physics, first, ((int) Math.round(Math.sqrt(total))));
        GDAbsorbus.resize(physics, second, ((int) Math.round(reduced)));
        physics.velocity(first, (vx * original + otherX * transferred) / total, (vy * original + otherY * transferred) / total);
        return true;
    }

    private static void center(final GDGameLayer layer, final int x, final int y) throws Exception {
        layer.setPosition(layer.getXP() + x - layer.@gdObject.CenterX(), layer.getYP() + y - layer.@gdObject.CenterY(), layer.getZP());
        layer.updateGDObject(0);
    }

    private static void resize(final GDPhysicsWorld physics, final GDGameLayer layer, final int size) throws Exception {
        final GDObject anyType = layer.@gdObject;
        final int x = anyType.CenterX();
        final int y = anyType.CenterY();
        anyType.@scaleX = ((float) (anyType.@scaleX * ((float) (((float) size) / Math.max(1, anyType.@width)))));
        anyType.@scaleY = ((float) (anyType.@scaleY * ((float) (((float) size) / Math.max(1, anyType.@height)))));
        anyType.updateSize(size, size);
        layer.updateSize();
        layer.setScalable();
        GDAbsorbus.center(layer, x, y);
        physics.resizeCircle(layer, size);
    }

}


