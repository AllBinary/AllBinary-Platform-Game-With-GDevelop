/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.IdentityHashMap;
import java.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.util.BasicArrayList;

/** Integrates one flock per object collection. All steering uses the same pre-step positions. */
@groovy.transform.CompileStatic
public final class GDFlock {
    private final WeakHashMap<GDGameLayer, Bird> flock = new WeakHashMap<>();

    private final IdentityHashMap<BasicArrayList, Long> stepped = new IdentityHashMap<>();

    private Bird[] birds = new Bird[0];

    private static final class Bird {
        @groovy.transform.PackageScope double x;

        @groovy.transform.PackageScope double y;

        @groovy.transform.PackageScope double vx;

        @groovy.transform.PackageScope double vy;

        @groovy.transform.PackageScope double ax;

        @groovy.transform.PackageScope double ay;

        @groovy.transform.PackageScope double requestX;

        @groovy.transform.PackageScope double requestY;

        @groovy.transform.PackageScope double speed = 360;

        @groovy.transform.PackageScope double acceleration = 360;

        @groovy.transform.PackageScope double cohesion = 1;

        @groovy.transform.PackageScope double separation = 10;

        @groovy.transform.PackageScope double alignment = 1;

        @groovy.transform.PackageScope double cohesionRadius = 64;

        @groovy.transform.PackageScope double separationRadius = 32;

        @groovy.transform.PackageScope double alignmentRadius = 48;

        @groovy.transform.PackageScope boolean rotate = true;

        @groovy.transform.PackageScope boolean configured;

        @groovy.transform.PackageScope int changed;

        @groovy.transform.PackageScope void point(final double dx, final double dy, final double weight) {
            final double length = Math.hypot(dx, dy);
            if (length > 0) {
                this.@requestX += weight * dx / length;
                this.@requestY += weight * dy / length;
            }
        }

        @groovy.transform.PackageScope void steer(final Bird[] neighbors, final int size) {
            double separateX = 0;
            double separateY = 0;
            double alignX = 0;
            double alignY = 0;
            double gatherX = 0;
            double gatherY = 0;
            final double close = this.separationRadius * this.separationRadius;
            final double parallel = this.alignmentRadius * this.alignmentRadius;
            final double gather = this.cohesionRadius * this.cohesionRadius;
            for (int i = 0; i < size; i++) {
                final Bird other = neighbors[i];
                if (other === this) {
                    continue;
                }
                final double dx = other.@x - this.x;
                final double dy = other.@y - this.y;
                final double distance = dx * dx + dy * dy;
                if (distance < close && distance > 0) {
                    separateX -= dx / distance;
                    separateY -= dy / distance;
                }
                if (distance < parallel) {
                    alignX += other.@vx;
                    alignY += other.@vy;
                }
                if (distance < gather) {
                    gatherX += dx;
                    gatherY += dy;
                }
            }
            this.point(separateX, separateY, this.separation);
            this.point(alignX, alignY, this.alignment);
            this.point(gatherX, gatherY, this.cohesion);
            final double desired = Math.hypot(this.requestX, this.requestY);
            final double factor = desired > 0 ? this.speed / desired : 0;
            this.@ax = this.requestX * factor - this.vx;
            this.@ay = this.requestY * factor - this.vy;
            final double length = Math.hypot(this.ax, this.ay);
            if (length > this.acceleration) {
                this.@ax *= this.acceleration / length;
                this.@ay *= this.acceleration / length;
            }
            this.@requestX = 0;
            this.@requestY = 0;
        }

        @groovy.transform.PackageScope void move(final GDGameLayer layer, final double seconds) throws Exception {
            final double oldX = this.vx;
            final double oldY = this.vy;
            this.@vx += this.ax * seconds;
            this.@vy += this.ay * seconds;
            final double length = Math.hypot(this.vx, this.vy);
            if (length > this.speed) {
                this.@vx *= this.speed / length;
                this.@vy *= this.speed / length;
            }
            this.@x += (oldX + this.vx) * seconds * 0.5d;
            this.@y += (oldY + this.vy) * seconds * 0.5d;
            final GDObject anyType = layer.@gdObject;
            anyType.setX(((int) Math.round(this.x)));
            anyType.setY(((int) Math.round(this.y)));
            if (this.rotate && length > 0) {
                final short heading = ((short) Math.floorMod(((int) Math.round(Math.toDegrees(Math.atan2(this.vy, this.vx)))), 360));
                if (layer.@worldImage.length > 0) {
                    // The world renderer rotates the source on draw. Avoid rotating the unused animation too.
                    anyType.setAngle(heading);
                } else {
                    anyType.setAngle(heading, layer);
                }
            }
            layer.updatePosition();
        }

    }

    private Bird bird(final GDGameLayer layer) {
        if (!this.flock.containsKey(layer)) {
            final Bird bird = new Bird();
            bird.@x = layer.getXP();
            bird.@y = layer.getYP();
            this.flock.put(layer, bird);
        }
        return this.flock.get(layer);
    }

    @groovy.transform.PackageScope void set(final GDGameLayer layer, final String key, final double value) {
        final Bird bird = this.bird(layer);
        bird.@changed |= GDFlock.settingMask(key);
        GDFlock.apply(bird, key, value);
    }

    private static int settingMask(final String key) {
        switch (key) {
            case 'MaxSpeed':
                return 1;
            case 'MaxAcceleration':
                return 2;
            case 'AlignmentWeight':
                return 4;
            case 'SeparationWeight':
                return 8;
            case 'CohesionWeight':
                return 16;
            case 'AlignmentRadius':
                return 32;
            case 'SeparationRadius':
                return 64;
            case 'CohesionRadius':
                return 128;
            default:
                return 0;
        }
    }

    public boolean needsConfiguration(final GDGameLayer layer) {
        return !this.bird(layer).@configured;
    }

    public void initial(final GDGameLayer layer, final String key, final double value) {
        final Bird bird = this.bird(layer);
        if ((bird.@changed & GDFlock.settingMask(key)) == 0) {
            GDFlock.apply(bird, key, value);
        }
    }

    private static void apply(final Bird bird, final String key, final double value) {
        switch (key) {
            case 'MaxSpeed':
                bird.@speed = Math.max(0, value);
                break;
            case 'MaxAcceleration':
                bird.@acceleration = Math.max(0, value);
                break;
            case 'AlignmentWeight':
                bird.@alignment = value;
                break;
            case 'SeparationWeight':
                bird.@separation = value;
                break;
            case 'CohesionWeight':
                bird.@cohesion = value;
                break;
            case 'AlignmentRadius':
                bird.@alignmentRadius = Math.max(0, value);
                break;
            case 'SeparationRadius':
                bird.@separationRadius = Math.max(0, value);
                break;
            case 'CohesionRadius':
                bird.@cohesionRadius = Math.max(0, value);
                break;
        }
    }

    @groovy.transform.PackageScope void seek(final GDGameLayer layer, final GDGameLayer target, final double weight) {
        this.seek(layer, target.@gdObject.CenterX(), target.@gdObject.CenterY(), weight);
    }

    @groovy.transform.PackageScope void seek(final GDGameLayer layer, final double x, final double y, final double weight) {
        this.bird(layer).point(x - layer.@gdObject.CenterX(), y - layer.@gdObject.CenterY(), weight);
    }

    @groovy.transform.PackageScope void avoid(final GDGameLayer layer, final double x, final double y, final double radius, final double weight) {
        final Bird bird = this.bird(layer);
        final double speed = Math.hypot(bird.@vx, bird.@vy);
        if (speed == 0 || radius <= 0) {
            return;
        }
        final double dx = x - layer.@gdObject.CenterX();
        final double dy = y - layer.@gdObject.CenterY();
        final double distance = (bird.@vy * dx - bird.@vx * dy) / speed;
        if (distance > 0 && distance < radius) {
            bird.point(-dy, dx, weight);
        } else if (distance < 0 && distance > -radius) {
            bird.point(dy, -dx, weight);
        }
    }

    public void step(final BasicArrayList layers, final long frame, final long elapsed, final boolean rotate) throws Exception {
        if (this.stepped.containsKey(layers) && this.stepped.get(layers) == frame) {
            return;
        }
        this.stepped.put(layers, frame);
        final int size = layers.size();
        if (this.birds.length < size) {
            this.@birds = new Bird[size];
        }
        for (int i = 0; i < size; i++) {
            final GDGameLayer layer = ((GDGameLayer) layers.get(i));
            final Bird bird = this.bird(layer);
            if (layer.getXP() != Math.round(bird.@x)) {
                bird.@x = layer.getXP();
            }
            if (layer.getYP() != Math.round(bird.@y)) {
                bird.@y = layer.getYP();
            }
            bird.@rotate = rotate;
            bird.@configured = true;
            this.birds[i] = bird;
        }
        for (int i = 0; i < size; i++) {
            this.birds[i].steer(this.birds, size);
        }
        final double seconds = Math.max(0, elapsed) * 0.001d;
        for (int i = 0; i < size; i++) {
            this.birds[i].move(((GDGameLayer) layers.get(i)), seconds);
        }
    }

    @groovy.transform.PackageScope void remove(final GDGameLayer layer) {
        this.flock.remove(layer);
    }

    @groovy.transform.PackageScope void clear() {
        this.flock.clear();
        this.stepped.clear();
        this.@birds = new Bird[0];
    }

}


