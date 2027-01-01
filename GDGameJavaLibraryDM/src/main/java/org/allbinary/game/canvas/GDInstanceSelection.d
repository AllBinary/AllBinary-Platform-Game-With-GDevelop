// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDInstanceSelection;

import jall;
static import java_util_ArrayList;
static import java_util_IdentityHashMap;
static import java_util_Random;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;

//Picks are scoped by the generated condition/action IDs, including parent event picks.
final class GDInstanceSelection : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias IdentityHashMap = java_util_IdentityHashMap.IdentityHashMap;
    alias Random = java_util_Random.Random;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    private IdentityHashMap members; alias members_jfield = members;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDInstanceSelection()
{
    this.members = new IdentityHashMap();
}

this()
{
    this.jfields_GDInstanceSelection();
}
    

    void reset()
    {
        this.members.clear();
    }
    

    void include(GDGameLayer layer)
    {
        this.members.put(layer, Boolean.TRUE);
    }
    

    bool includes(GDGameLayer layer)
    {
        return Boolean.TRUE.equals(jcast!(Boolean)(this.members.get(layer)));
    }
    

    void consider(GDGameLayer layer)
    {
        if (!this.members.containsKey(layer)) {
            this.members.put(layer, Boolean.FALSE);
        }
    }
    

    void restrict(ArrayList layers)
    {
        for (int i = layers.size() - 1; i >= 0; i--) {
            GDGameLayer layer = jcast!(GDGameLayer)(layers.get(i));
            if (Boolean.FALSE.equals(jcast!(Boolean)(this.members.get(layer)))) {
                layers.remove(i);
            }
        }
    }
    

    bool choose(ArrayList layers, Random random)
    {
        int live = 0;
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(layers)) {
            this.consider(layer);
            if (!layer.isDestroyed()) {
                live++;
            }
        }
        if (live == 0) {
            return false;
        }
        int index = random.nextInt(live);
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(layers)) {
            if (!layer.isDestroyed() && index-- == 0) {
                this.include(layer);
                return true;
            }
        }
        return false;
    }
    

    bool facing(ArrayList subjects, ArrayList targets, double tolerance, bool inverted)
    {
        bool matched = false;
        if (!inverted) {
            foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(targets)) {
                this.consider(layer);
            }
        }
        foreach (GDGameLayer first; jiterableOf!(GDGameLayer)(subjects)) {
            this.consider(first);
            if (first.isDestroyed()) {
                continue;
            }
            GDObject subject = first.gdObject;
            double x = cast(double) (subject.X()) + cast(double) (subject.width_jfield) * 0.5;
            double y = cast(double) (subject.Y()) + cast(double) (subject.height_jfield) * 0.5;
            bool any = false;
            foreach (GDGameLayer second; jiterableOf!(GDGameLayer)(targets)) {
                if (first is second || second.isDestroyed()) {
                    continue;
                }
                GDObject target = second.gdObject;
                double dx = cast(double) (target.X()) + cast(double) (target.width_jfield) * 0.5 - x;
                double dy = cast(double) (target.Y()) + cast(double) (target.height_jfield) * 0.5 - y;
                double angle = Math.toDegrees(Math.atan2(dy, dx));
                double delta = Math.IEEEremainder(cast(double) (subject.Angle()) - angle, 360.0);
                if (Math.abs(delta) <= tolerance * 0.5) {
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

