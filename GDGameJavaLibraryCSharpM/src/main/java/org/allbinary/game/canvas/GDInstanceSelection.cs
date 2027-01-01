// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Random = java.util.Random;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDObject = org.allbinary.game.layout.GDObject;

namespace org.allbinary.game.canvas;

// Picks are scoped by the generated condition/action IDs, including parent event picks. 
public class GDInstanceSelection
{
    private readonly IdentityHashMap<GDGameLayer, bool?> members = new IdentityHashMap<GDGameLayer, bool?>();
    public virtual void reset()
    {
        this.members.clear();
    }

    public virtual void include(GDGameLayer layer)
    {
        this.members.put(layer, true);
    }

    public virtual bool includes(GDGameLayer layer)
    {
        return true.Equals(this.members.get(layer));
    }

    public virtual void consider(GDGameLayer layer)
    {
        if (!this.members.containsKey(layer)) {
            this.members.put(layer, false);
        }
    }

    public virtual void restrict(ArrayList<GDGameLayer> layers)
    {
        for (int i = layers.size() - 1; i >= 0; i--) {
            GDGameLayer layer = layers.get(i);
            if (false.Equals(this.members.get(layer))) {
                layers.remove(i);
            }
        }
    }

    // throws Exception
    public virtual bool choose(ArrayList<GDGameLayer> layers, Random random)
    {
        int live = 0;
        foreach (GDGameLayer layer_swtLocal0 in layers) {
            this.consider(layer_swtLocal0);
            if (!layer_swtLocal0.isDestroyed()) {
                live++;
            }
        }
        if (live == 0) {
            return false;
        }
        int index = random.nextInt(live);
        foreach (GDGameLayer layer_swtLocal1 in layers) {
            if (!layer_swtLocal1.isDestroyed() && index-- == 0) {
                this.include(layer_swtLocal1);
                return true;
            }
        }
        return false;
    }

    // throws Exception
    public virtual bool facing(ArrayList<GDGameLayer> subjects, ArrayList<GDGameLayer> targets, double tolerance, bool inverted)
    {
        bool matched = false;
        if (!inverted) {
            foreach (GDGameLayer layer in targets) {
                this.consider(layer);
            }
        }
        foreach (GDGameLayer first in subjects) {
            this.consider(first);
            if (first.isDestroyed()) {
                continue;
            }
            GDObject subject = first.gdObject;
            double x = subject.X() + subject.width * 0.5;
            double y = subject.Y() + subject.height * 0.5;
            bool any = false;
            foreach (GDGameLayer second in targets) {
                if (first == second || second.isDestroyed()) {
                    continue;
                }
                GDObject target = second.gdObject;
                double dx = target.X() + target.width * 0.5 - x;
                double dy = target.Y() + target.height * 0.5 - y;
                double angle = ((Math.Atan2(dy, dx)) * 57.29577951308232);
                double delta = global::java.lang.JavaMath.IEEEremainder(subject.Angle() - angle, 360.0);
                if (JavaOps.abs(delta) <= tolerance * 0.5) {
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

