package org.allbinary.game.spine;

import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

/** Named sprite fallback for projects whose skeletal clips have already been converted. */
public final class GDPartialFromSpineAnimation {
    private final GDObject object;

    public GDPartialFromSpineAnimation(final GDObject object) {
        if (object == null) { throw new IllegalArgumentException("Missing sprite"); }
        this.object = object;
    }

    public String getAnimationName() {
        return this.object.getAnimationFromIndex(this.object.Animation());
    }

    public boolean setAnimation(final String name) {
        return GDPartialFromSpineAnimation.select(this.object, name);
    }

    private static boolean select(final GDObject object, final String name) {
        if (name == null || (name.length() == 0)) { return false; }
        return object.setAnimation(object.getAnimation(name));
    }

    /** Reset the sprite player only when the generated object changed its selection. */
    public static boolean setLayerAnimation(final GDGameLayer layer, final String name) {
        if (!GDPartialFromSpineAnimation.select(layer.gdObject, name)) { return false; }
        layer.resetAnimation();
        return true;
    }
}
