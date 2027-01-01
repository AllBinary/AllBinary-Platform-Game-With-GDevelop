/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.Random;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

/** Picks are scoped by the generated condition/action IDs, including parent event picks. */
@groovy.transform.CompileStatic
final class GDInstanceSelection {
    private final IdentityHashMap<GDGameLayer, Boolean> members = new IdentityHashMap<>();

    @groovy.transform.PackageScope void reset() {
        this.members.clear();
    }

    @groovy.transform.PackageScope void include(final GDGameLayer layer) {
        this.members.put(layer, Boolean.TRUE);
    }

    @groovy.transform.PackageScope boolean includes(final GDGameLayer layer) {
        return Boolean.TRUE.equals(this.members.get(layer));
    }

    @groovy.transform.PackageScope void consider(final GDGameLayer layer) {
        if (!this.members.containsKey(layer)) {
            this.members.put(layer, Boolean.FALSE);
        }
    }

    @groovy.transform.PackageScope void restrict(final ArrayList<GDGameLayer> layers) {
        for (int i = layers.size() - 1; i >= 0; i--) {
            final GDGameLayer layer = layers.get(i);
            if (Boolean.FALSE.equals(this.members.get(layer))) {
                layers.remove(i);
            }
        }
    }

    @groovy.transform.PackageScope boolean choose(final ArrayList<GDGameLayer> layers, final Random random) throws Exception {
        int live = 0;
        for (final GDGameLayer layer : layers) {
            this.consider(layer);
            if (!layer.isDestroyed()) {
                live++;
            }
        }
        if (live == 0) {
            return false;
        }
        int index = random.nextInt(live);
        for (final GDGameLayer layer : layers) {
            if (!layer.isDestroyed() && index-- == 0) {
                this.include(layer);
                return true;
            }
        }
        return false;
    }

    // EstTourne interprets the tolerance as the full angle of the cone.
    @groovy.transform.PackageScope boolean facing(final ArrayList<GDGameLayer> subjects, final ArrayList<GDGameLayer> targets, final double tolerance, final boolean inverted) throws Exception {
        boolean matched = false;
        if (!inverted) {
            for (final GDGameLayer layer : targets) {
                this.consider(layer);
            }
        }
        for (final GDGameLayer first : subjects) {
            this.consider(first);
            if (first.isDestroyed()) {
                continue;
            }
            final GDObject subject = first.@gdObject;
            final double x = subject.X() + subject.@width * 0.5d;
            final double y = subject.Y() + subject.@height * 0.5d;
            boolean any = false;
            for (final GDGameLayer second : targets) {
                if (first === second || second.isDestroyed()) {
                    continue;
                }
                final GDObject target = second.@gdObject;
                final double dx = target.X() + target.@width * 0.5d - x;
                final double dy = target.Y() + target.@height * 0.5d - y;
                final double angle = Math.toDegrees(Math.atan2(dy, dx));
                final double delta = Math.IEEEremainder(subject.Angle() - angle, 360.0d);
                if (Math.abs(delta) <= tolerance * 0.5d) {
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


