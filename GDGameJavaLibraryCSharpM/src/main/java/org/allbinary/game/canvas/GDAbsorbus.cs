// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDObject = org.allbinary.game.layout.GDObject;

namespace org.allbinary.game.canvas;

// Native implementation of the supplied Absorbus event functions. 
public class GDAbsorbus
{
    private const float REFERENCE_DIAMETER = 124f;
    private GDAbsorbus()
    {
    }

    private static GDGameLayer selected(ArrayList<GDGameLayer> candidates, GDGameLayer[] picked, int slot, bool newest)
    {
        if (slot >= 0 && slot < picked.Length && candidates.contains(picked[slot])) {
            return picked[slot];
        }
        foreach (GDGameLayer candidate in picked) {
            if (candidate != null && candidates.contains(candidate)) {
                return candidate;
            }
        }
        return candidates.get((newest ? candidates.size() - 1 : 0));
    }

    // throws Exception
    public static bool execute(GDInstruction data, string action, GDGameLayer[] picked, int sourceSlot, int targetSlot)
    {
        bool place = action.Equals("Absorbus::PlaceImage");
        bool remove = action.Equals("Absorbus::RemoveWithImage");
        ArrayList<GDGameLayer> sources = new ArrayList<GDGameLayer>();
        ArrayList<GDGameLayer> targets = new ArrayList<GDGameLayer>();
        data.collect(data.p(1), sources);
        data.collect(data.p((place || remove ? 2 : 3)), targets);
        if (sources.isEmpty() || targets.isEmpty()) {
            return false;
        }
        GDGameLayer first = GDAbsorbus.selected(sources, picked, sourceSlot, place);
        if (first.isDestroyed()) {
            return false;
        }
        if (remove) {
            bool attached = false;
            foreach (GDGameLayer image in targets) {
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
        GDGameLayer second = GDAbsorbus.selected(targets, picked, targetSlot, place);
        if (second == first || second.isDestroyed()) {
            return false;
        }
        if (place) {
            float scale = JavaOps.div(first.gdObject.width, GDAbsorbus.REFERENCE_DIAMETER);
            second.gdObject.scaleX = scale;
            second.gdObject.scaleY = scale;
            second.setScalable();
            GDAbsorbus.center(second, first.gdObject.CenterX(), first.gdObject.CenterY());
            return true;
        }
        GDPhysicsWorld physics = data.state.physics();
        if (!physics.ready()) {
            return false;
        }
        double dx = second.gdObject.CenterX() - first.gdObject.CenterX();
        double dy = second.gdObject.CenterY() - first.gdObject.CenterY();
        double vx = physics.velocity(first, true);
        double vy = physics.velocity(first, false);
        double otherX = physics.velocity(second, true);
        double otherY = physics.velocity(second, false);
        if (action.Equals("Absorbus::AreGoingNearer")) {
            return dx * (vx - otherX) + dy * (vy - otherY) > 0.0;
        }
        double diameter = first.gdObject.width;
        double other = second.gdObject.width;
        double reduced = Math.Max(0, 2 * global::java.lang.JavaMath.hypot(dx, dy) - diameter);
        if (reduced >= other || diameter <= 0.0) {
            return false;
        }
        double original = diameter * diameter;
        double transferred = other * other - reduced * reduced;
        double total = original + transferred;
        GDAbsorbus.resize(physics, first, ((int) global::java.lang.JavaMath.round(Math.Sqrt(total))));
        GDAbsorbus.resize(physics, second, ((int) global::java.lang.JavaMath.round(reduced)));
        physics.velocity(first, (vx * original + otherX * transferred) / total, (vy * original + otherY * transferred) / total);
        return true;
    }

    // throws Exception
    private static void center(GDGameLayer layer, int x, int y)
    {
        layer.setPosition(layer.getXP() + x - layer.gdObject.CenterX(), layer.getYP() + y - layer.gdObject.CenterY(), layer.getZP());
        layer.updateGDObject(0);
    }

    // throws Exception
    private static void resize(GDPhysicsWorld physics, GDGameLayer layer, int size)
    {
        GDObject anyType = layer.gdObject;
        int x = anyType.CenterX();
        int y = anyType.CenterY();
        anyType.scaleX *= ((float) size) / Math.Max(1, anyType.width);
        anyType.scaleY *= ((float) size) / Math.Max(1, anyType.height);
        anyType.updateSize(size, size);
        layer.updateSize();
        layer.setScalable();
        GDAbsorbus.center(layer, x, y);
        physics.resizeCircle(layer, size);
    }

}

