// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Native implementation of the supplied Absorbus event functions. 
class GDAbsorbus : JObjectBase
{
    

    GDAbsorbus@ jinit_GDAbsorbus()
    {
        return this;
    }
}

namespace GDAbsorbus
{
    const float REFERENCE_DIAMETER = 124.0f;
    

    GDGameLayer@ selected(ArrayList@ candidates, GDGameLayer@[]@ picked, int slot, bool newest)
    {
        if (slot >= 0 && slot < int(picked.length()) && candidates.contains(picked[slot])) {
            return picked[slot];
        }
        { auto@ jeach0 = picked; for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
            GDGameLayer@ candidate = jeach0[jindex0];
            if (candidate !is null && candidates.contains(candidate)) {
                return candidate;
            }
        } }
        return (cast<GDGameLayer>(candidates.get((newest ? candidates.size() - 1 : 0))));
    }
    

    bool execute(GDInstruction@ data, string action, GDGameLayer@[]@ picked, int sourceSlot, int targetSlot)
    {
        bool place = (action == "Absorbus::PlaceImage");
        bool remove = (action == "Absorbus::RemoveWithImage");
        ArrayList@ sources = ArrayList().jinit_ArrayList();
        ArrayList@ targets = ArrayList().jinit_ArrayList();
        data.collect(data.p(1), sources);
        data.collect(data.p((place || remove ? 2 : 3)), targets);
        if (sources.isEmpty() || targets.isEmpty()) {
            return false;
        }
        GDGameLayer@ first = GDAbsorbus::selected(sources, picked, sourceSlot, place);
        if (first.isDestroyed()) {
            return false;
        }
        if (remove) {
            bool attached = false;
            { Iterator@ jeach1 = targets.iterator(); while (jeach1.hasNext()) {
                GDGameLayer@ image = cast<GDGameLayer>(jeach1.next());
                if (!image.isDestroyed() && data.state.attached(image, first)) {
                    image.setDestroyed(true);
                    attached = true;
                }
            } }
            if (attached) {
                first.setDestroyed(true);
            }
            return attached;
        }
        GDGameLayer@ second = GDAbsorbus::selected(targets, picked, targetSlot, place);
        if (second is first || second.isDestroyed()) {
            return false;
        }
        if (place) {
            float scale = first.gdObject.width / GDAbsorbus::REFERENCE_DIAMETER;
            second.gdObject.scaleX = scale;
            second.gdObject.scaleY = scale;
            second.setScalable();
            GDAbsorbus::center(second, first.gdObject.CenterX(), first.gdObject.CenterY());
            return true;
        }
        GDPhysicsWorld@ physics = data.state.physics();
        if (!physics.ready()) {
            return false;
        }
        double dx = double(second.gdObject.CenterX() - first.gdObject.CenterX());
        double dy = double(second.gdObject.CenterY() - first.gdObject.CenterY());
        double vx = physics.velocity(first, true);
        double vy = physics.velocity(first, false);
        double otherX = physics.velocity(second, true);
        double otherY = physics.velocity(second, false);
        if ((action == "Absorbus::AreGoingNearer")) {
            return 0.0 < dx * (vx - otherX) + dy * (vy - otherY);
        }
        double diameter = first.gdObject.width;
        double other = second.gdObject.width;
        double reduced = Math::max(0, 2.0 * Math::hypot(dx, dy) - diameter);
        if (other <= reduced || diameter <= 0.0) {
            return false;
        }
        double original = diameter * diameter;
        double transferred = other * other - reduced * reduced;
        double total = original + transferred;
        GDAbsorbus::resize(physics, first, int(Math::round(Math::sqrt(total))));
        GDAbsorbus::resize(physics, second, int(Math::round(reduced)));
        physics.velocity(first, (total == 0 ? jdiv(total, (vx * original + otherX * transferred)) : (vx * original + otherX * transferred) / total), (total == 0 ? jdiv(total, (vy * original + otherY * transferred)) : (vy * original + otherY * transferred) / total));
        return true;
    }
    

    void center(GDGameLayer@ layer, int x, int y)
    {
        auto jo1 = layer.getXP() + x - layer.gdObject.CenterX(); auto jo2 = layer.getYP() + y - layer.gdObject.CenterY(); layer.setPosition(jo1, jo2, layer.getZP());
        layer.updateGDObject(0);
    }
    

    void resize(GDPhysicsWorld@ physics, GDGameLayer@ layer, int size)
    {
        GDObject@ anyType = layer.gdObject;
        int x = anyType.CenterX();
        int y = anyType.CenterY();
        anyType.scaleX *= float(size) / Math::max(1, anyType.width);
        anyType.scaleY *= float(size) / Math::max(1, anyType.height);
        anyType.updateSize(size, size);
        layer.updateSize();
        layer.setScalable();
        GDAbsorbus::center(layer, x, y);
        physics.resizeCircle(layer, size);
    }
}

