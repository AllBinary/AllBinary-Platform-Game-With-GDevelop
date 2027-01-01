// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDAbsorbus;

import jall;
static import java_util_ArrayList;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_canvas_GDPhysicsWorld;
static import org_allbinary_game_canvas_GDInstruction;

//Native implementation of the supplied Absorbus event functions.
final class GDAbsorbus : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GDPhysicsWorld = org_allbinary_game_canvas_GDPhysicsWorld.GDPhysicsWorld;
    alias GDInstruction = org_allbinary_game_canvas_GDInstruction.GDInstruction;
    enum float REFERENCE_DIAMETER = 124.0f;
    

    this()
    {
    }
    

    static GDGameLayer selected(ArrayList candidates, GDGameLayer[] picked, int slot, bool newest)
    {
        if (slot >= 0 && slot < cast(int) picked.length && candidates.contains(picked[slot])) {
            return picked[slot];
        }
        foreach (GDGameLayer candidate; picked) {
            if (candidate !is null && candidates.contains(candidate)) {
                return candidate;
            }
        }
        return (jcast!(GDGameLayer)(candidates.get((newest ? candidates.size() - 1 : 0))));
    }
    

    static bool execute(GDInstruction data, string action, GDGameLayer[] picked, int sourceSlot, int targetSlot)
    {
        bool place = jstring_equals(action, "Absorbus::PlaceImage");
        bool remove = jstring_equals(action, "Absorbus::RemoveWithImage");
        ArrayList sources = new ArrayList();
        ArrayList targets = new ArrayList();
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
            foreach (GDGameLayer image; jiterableOf!(GDGameLayer)(targets)) {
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
        if (second is first || second.isDestroyed()) {
            return false;
        }
        if (place) {
            float scale = first.gdObject.width_jfield / GDAbsorbus.REFERENCE_DIAMETER;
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
        double dx = cast(double) (second.gdObject.CenterX() - first.gdObject.CenterX());
        double dy = cast(double) (second.gdObject.CenterY() - first.gdObject.CenterY());
        double vx = physics.velocity(first, true);
        double vy = physics.velocity(first, false);
        double otherX = physics.velocity(second, true);
        double otherY = physics.velocity(second, false);
        if (jstring_equals(action, "Absorbus::AreGoingNearer")) {
            return dx * (vx - otherX) + dy * (vy - otherY) > 0.0;
        }
        double diameter = first.gdObject.width_jfield;
        double other = second.gdObject.width_jfield;
        double reduced = Math.max(0, 2.0 * Math.hypot(dx, dy) - diameter);
        if (reduced >= other || diameter <= 0.0) {
            return false;
        }
        double original = diameter * diameter;
        double transferred = other * other - reduced * reduced;
        double total = original + transferred;
        GDAbsorbus.resize(physics, first, jprim!(int)(Math.round(Math.sqrt(total))));
        GDAbsorbus.resize(physics, second, jprim!(int)(Math.round(reduced)));
        physics.velocity(first, (vx * original + otherX * transferred) / total, (vy * original + otherY * transferred) / total);
        return true;
    }
    

    static void center(GDGameLayer layer, int x, int y)
    {
        layer.setPosition(layer.getXP() + x - layer.gdObject.CenterX(), layer.getYP() + y - layer.gdObject.CenterY(), layer.getZP());
        layer.updateGDObject(0);
    }
    

    static void resize(GDPhysicsWorld physics, GDGameLayer layer, int size)
    {
        GDObject anyType = layer.gdObject;
        int x = anyType.CenterX();
        int y = anyType.CenterY();
        jop!"*"(anyType.scaleX, cast(float) (size) / Math.max(1, anyType.width_jfield));
        jop!"*"(anyType.scaleY, cast(float) (size) / Math.max(1, anyType.height_jfield));
        anyType.updateSize(size, size);
        layer.updateSize();
        layer.setScalable();
        GDAbsorbus.center(layer, x, y);
        physics.resizeCircle(layer, size);
    }
}

