// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Picks are scoped by the generated condition/action IDs, including parent event picks. 
class GDInstanceSelection : JObjectBase
{
    IdentityHashMap@ members_GDInstanceSelection;

    // Java field initializers run after the super constructor
    void jfields_GDInstanceSelection()
    {
    @this.members_GDInstanceSelection = IdentityHashMap().jinit_IdentityHashMap();
    }

    GDInstanceSelection@ jinit_GDInstanceSelection()
    {
        this.jfields_GDInstanceSelection();
        return this;
    }
    

    void reset()
    {
        this.members_GDInstanceSelection.clear();
    }
    

    void include(GDGameLayer@ layer)
    {
        this.members_GDInstanceSelection.put(layer, Boolean::TRUE);
    }
    

    bool includes(GDGameLayer@ layer)
    {
        return Boolean::TRUE.equals(cast<JBoolean>(this.members_GDInstanceSelection.get(layer)));
    }
    

    void consider(GDGameLayer@ layer)
    {
        if (!this.members_GDInstanceSelection.containsKey(layer)) {
            this.members_GDInstanceSelection.put(layer, Boolean::FALSE);
        }
    }
    

    void restrict(ArrayList@ layers)
    {
        for (int i = layers.size() - 1; i >= 0; i--) {
            GDGameLayer@ layer = cast<GDGameLayer>(layers.get(i));
            if (Boolean::FALSE.equals(cast<JBoolean>(this.members_GDInstanceSelection.get(layer)))) {
                layers.remove(i);
            }
        }
    }
    

    bool choose(ArrayList@ layers, Random@ random)
    {
        int live = 0;
        { Iterator@ jeach0 = layers.iterator(); while (jeach0.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach0.next());
            this.consider(layer);
            if (!layer.isDestroyed()) {
                live++;
            }
        } }
        if (live == 0) {
            return false;
        }
        int index = random.nextInt(live);
        { Iterator@ jeach1 = layers.iterator(); while (jeach1.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach1.next());
            if (!layer.isDestroyed() && index-- == 0) {
                this.include(layer);
                return true;
            }
        } }
        return false;
    }
    

    bool facing(ArrayList@ subjects, ArrayList@ targets, double tolerance, bool inverted)
    {
        bool matched = false;
        if (!inverted) {
            { Iterator@ jeach2 = targets.iterator(); while (jeach2.hasNext()) {
                GDGameLayer@ layer = cast<GDGameLayer>(jeach2.next());
                this.consider(layer);
            } }
        }
        { Iterator@ jeach3 = subjects.iterator(); while (jeach3.hasNext()) {
            GDGameLayer@ first = cast<GDGameLayer>(jeach3.next());
            this.consider(first);
            if (first.isDestroyed()) {
                continue;
            }
            GDObject@ subject = first.gdObject;
            double x = double(subject.X()) + double(subject.width) * 0.5;
            double y = double(subject.Y()) + double(subject.height) * 0.5;
            bool any = false;
            { Iterator@ jeach4 = targets.iterator(); while (jeach4.hasNext()) {
                GDGameLayer@ second = cast<GDGameLayer>(jeach4.next());
                if (first is second || second.isDestroyed()) {
                    continue;
                }
                GDObject@ target = second.gdObject;
                double dx = double(target.X()) + double(target.width) * 0.5 - x;
                double dy = double(target.Y()) + double(target.height) * 0.5 - y;
                double angle = Math::toDegrees(Math::atan2(dy, dx));
                double delta = Math::IEEEremainder(double(subject.Angle()) - angle, 360.0);
                if (Math::abs(delta) <= tolerance * 0.5) {
                    any = true;
                    if (!inverted) {
                        this.include(second);
                    }
                }
            } }
            if (any != inverted) {
                this.include(first);
                matched = true;
            }
        } }
        return matched;
    }
}

