/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;

/** Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. */
@groovy.transform.CompileStatic
public final class GDCurvePath {
    private static final class Track {
        @groovy.transform.PackageScope final ArrayList<double[]> points = new ArrayList<>();

        @groovy.transform.PackageScope double length;

        @groovy.transform.PackageScope double x;

        @groovy.transform.PackageScope double y;

        @groovy.transform.PackageScope double cx;

        @groovy.transform.PackageScope double cy;

        @groovy.transform.PackageScope void add(final double x, final double y) {
            if (!this.points.isEmpty()) {
                this.@length += Math.hypot(x - this.x, y - this.y);
            }
            this.@x = x;
            this.@y = y;
            this.points.add(new double[] {x, y, this.length});
        }

        @groovy.transform.PackageScope void cubic(final double a, final double b, final double c, final double d, final double e, final double f) {
            final double startX = this.x;
            final double startY = this.y;
            for (int i = 1; i <= 48; i++) {
                final double t = i / 48.0d;
                final double u = 1 - t;
                this.add(u * u * u * startX + 3 * u * u * t * a + 3 * u * t * t * c + t * t * t * e, u * u * u * startY + 3 * u * u * t * b + 3 * u * t * t * d + t * t * t * f);
            }
            this.@cx = c;
            this.@cy = d;
        }

        @groovy.transform.PackageScope void parse(final String svg) {
            int index = 0;
            char mode = ('M' as char);
            final double[] values = new double[6];
            int count = 0;
            while (index < svg.length()) {
                final char first = svg.charAt(index);
                if (Character.isWhitespace(first) || first == (',' as char)) {
                    index++;
                    continue;
                }
                if (Character.isLetter(first)) {
                    mode = first;
                    index++;
                    if (mode == ('z' as char) || mode == ('Z' as char)) {
                        this.add(this.points.get(0)[0], this.points.get(0)[1]);
                    }
                    continue;
                }
                final int start = index;
                if (first == ('-' as char) || first == ('+' as char)) {
                    index++;
                }
                while (index < svg.length() && Character.isDigit(svg.charAt(index))) {
                    index++;
                }
                if (index < svg.length() && svg.charAt(index) == ('.' as char)) {
                    index++;
                    while (index < svg.length() && Character.isDigit(svg.charAt(index))) {
                        index++;
                    }
                }
                final double base = Character.isLowerCase(mode) ? (count % 2 == 0 ? this.x : this.y) : 0;
                values[count++] = base + Double.parseDouble(svg.substring(start, index));
                jSwitchN82731: {
                    final char jSwitchValueN82731 = Character.toUpperCase(mode);
                    int jSwitchIndexN82731 = 4;
                    if (jSwitchValueN82731 == ('M' as char)) { jSwitchIndexN82731 = 0; } else if (jSwitchValueN82731 == ('L' as char)) { jSwitchIndexN82731 = 1; } else if (jSwitchValueN82731 == ('C' as char)) { jSwitchIndexN82731 = 2; } else if (jSwitchValueN82731 == ('S' as char)) { jSwitchIndexN82731 = 3; }
                    if (jSwitchIndexN82731 <= 1) {
                        if (count == 2) {
                            this.add(values[0], values[1]);
                            count = 0;
                        }
                        break jSwitchN82731;
                    }
                    if (jSwitchIndexN82731 <= 2) {
                        if (count == 6) {
                            this.cubic(values[0], values[1], values[2], values[3], values[4], values[5]);
                            count = 0;
                        }
                        break jSwitchN82731;
                    }
                    if (jSwitchIndexN82731 <= 3) {
                        if (count == 4) {
                            this.cubic(2 * this.x - this.cx, 2 * this.y - this.cy, values[0], values[1], values[2], values[3]);
                            count = 0;
                        }
                        break jSwitchN82731;
                    }
                    if (jSwitchIndexN82731 <= 4) {
                        throw new IllegalArgumentException('Unsupported SVG command ' + mode);
                    }
                }
            }
            if (count != 0 || this.length == 0) {
                throw new IllegalArgumentException('Incomplete SVG path');
            }
        }

    }

    private static final class Motion {
        @groovy.transform.PackageScope final Track track;

        @groovy.transform.PackageScope final double x;

        @groovy.transform.PackageScope final double y;

        @groovy.transform.PackageScope final boolean repeat;

        @groovy.transform.PackageScope double speed;

        @groovy.transform.PackageScope double target;

        @groovy.transform.PackageScope double acceleration;

        @groovy.transform.PackageScope double offset;

        @groovy.transform.PackageScope double angle;

        Motion(final Track track, final GDGameLayer layer, final boolean repeat) {
            this.@track = track;
            this.@x = layer.getXP() - track.@points.get(0)[0];
            this.@y = layer.getYP() - track.@points.get(0)[1];
            this.@repeat = repeat;
        }

    }

    private final HashMap<String, Track> paths = new HashMap<>();

    private final WeakHashMap<GDGameLayer, Motion> motions = new WeakHashMap<>();

    @groovy.transform.PackageScope void create(final String name, final String svg) {
        final Track track = new Track();
        track.parse(svg);
        this.paths.put(name, track);
    }

    @groovy.transform.PackageScope double endpoint(final String name, final boolean horizontal) {
        if (!this.paths.containsKey(name)) {
            return 0;
        }
        final Track track = this.paths.get(name);
        return horizontal ? track.@x : track.@y;
    }

    @groovy.transform.PackageScope void scale(final String name, final double x, final double y) {
        final Track result = new Track();
        for (final double[] point : this.paths.get(name).@points) {
            result.add(x * point[0], y * point[1]);
        }
        this.paths.put(name, result);
    }

    @groovy.transform.PackageScope void assign(final GDGameLayer owner, final String name, final boolean repeat) {
        this.motions.put(owner, new Motion(this.paths.get(name), owner, repeat));
    }

    @groovy.transform.PackageScope void position(final GDGameLayer owner, final double offset) {
        if (this.motions.containsKey(owner)) {
            this.motions.get(owner).@offset = offset;
        }
    }

    @groovy.transform.PackageScope void accelerate(final GDGameLayer owner, final double target, final double amount) {
        if (!this.motions.containsKey(owner)) {
            return;
        }
        final Motion motion = this.motions.get(owner);
        motion.@target = target;
        motion.@acceleration = Math.abs(amount);
    }

    public double speed(final GDGameLayer owner) {
        return this.motions.containsKey(owner) ? this.motions.get(owner).@speed : 0;
    }

    @groovy.transform.PackageScope double angle(final GDGameLayer owner) {
        return this.motions.containsKey(owner) ? this.motions.get(owner).@angle : 0;
    }

    public void step(final GDGameLayer layer, final long delta) throws Exception {
        if (!this.motions.containsKey(layer)) {
            return;
        }
        final Motion motion = this.motions.get(layer);
        final double change = motion.@acceleration * delta / 1000.0d;
        motion.@speed += Math.max(-change, Math.min(change, motion.@target - motion.@speed));
        final Track track = motion.@track;
        motion.@offset += motion.@speed * delta / 1000.0d;
        if (motion.@repeat) {
            motion.@offset -= Math.floor(motion.@offset / track.length) * track.length;
        } else {
            motion.@offset = Math.max(0, Math.min(track.length, motion.@offset));
        }
        int high = track.@points.size() - 1;
        int low = 0;
        while (high - low > 1) {
            final int middle = Math.divideExact((high + low), 2);
            if (track.@points.get(middle)[2] < motion.@offset) {
                low = middle;
            } else {
                high = middle;
            }
        }
        final double[] a = track.@points.get(low);
        final double[] b = track.@points.get(high);
        final double t = (motion.@offset - a[2]) / Math.max(0.000001d, b[2] - a[2]);
        motion.@angle = Math.toDegrees(Math.atan2(b[1] - a[1], b[0] - a[0])) + (motion.@speed < 0 ? 180 : 0);
        if (motion.@angle < 0) {
            motion.@angle += 360;
        }
        layer.@gdObject.setX(((int) Math.round(motion.@x + a[0] + (b[0] - a[0]) * t)));
        layer.@gdObject.setY(((int) Math.round(motion.@y + a[1] + (b[1] - a[1]) * t)));
        layer.updatePosition();
    }

}


