/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.Arrays;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDMarchingField;
import org.allbinary.game.layer.GDPrimitiveDrawing;

/** A PathPainter stroke advances once per scene frame, even when several conditions inspect it. */
@groovy.transform.CompileStatic
public final class GDFieldPath {
    private final double width;

    private final double height;

    private final double minimumLength;

    private double[] x = new double[32];

    private double[] y = new double[32];

    private int count;

    private long frame = -1;

    private double length;

    private boolean start;

    private boolean vertex;

    private boolean done;

    private boolean drawing;

    @groovy.transform.PackageScope double hitX;

    @groovy.transform.PackageScope double hitY;

    GDFieldPath(final double width, final double height, final double minimumLength) {
        this.@width = Math.max(1, width);
        this.@height = Math.max(1, height);
        this.@minimumLength = minimumLength;
    }

    private void append(final double x, final double y) {
        if (this.count == this.x.length) {
            this.@x = Arrays.copyOf(this.x, this.count * 2);
            this.@y = Arrays.copyOf(this.y, this.count * 2);
        }
        if (this.count > 0) {
            this.@length += Math.hypot(this.x[this.count - 1] - x, this.y[this.count - 1] - y);
        }
        this.x[this.count] = x;
        this.y[this.count] = y;
        this.count++;
    }

    @groovy.transform.PackageScope void reset(final boolean down, final double x, final double y) {
        this.@start = false;
        this.@vertex = false;
        this.@done = false;
        this.@drawing = down;
        this.@count = 0;
        this.@length = 0;
        if (down) {
            this.append(x, y);
        }
    }

    @groovy.transform.PackageScope boolean step(final long frame, final boolean down, final double x, final double y) {
        if (this.frame == frame) {
            return false;
        }
        this.@frame = frame;
        this.@start = false;
        this.@vertex = false;
        this.@done = false;
        if (!this.drawing && down) {
            this.reset(true, x, y);
            this.@start = true;
        } else if (this.drawing) {
            final int last = this.count - 1;
            if (Math.floor(x / this.width) != Math.floor(this.x[last] / this.width) || Math.floor(y / this.height) != Math.floor(this.y[last] / this.height)) {
                this.append(x, y);
                this.@vertex = true;
            }
            if (!down) {
                this.@drawing = false;
                this.@done = this.length >= this.minimumLength;
                this.@vertex = false;
            }
        }
        return true;
    }

    @groovy.transform.PackageScope boolean condition(final String type) {
        if (type.endsWith('::PathIsStarted')) {
            return this.start;
        }
        if (type.endsWith('::VertexIsAdded')) {
            return this.vertex;
        }
        if (type.endsWith('::PathIsDone')) {
            return this.done;
        }
        if (type.endsWith('::IsDrawingPath')) {
            return this.drawing;
        }
        if (type.endsWith('::PathIsLongEnough')) {
            return this.length >= this.minimumLength;
        }
        if (type.endsWith('::HasIntersection')) {
            return this.crossed();
        }
        return false;
    }

    private boolean crossed() {
        final int last = this.count - 1;
        if (last < 3) {
            return false;
        }
        final double ax = this.x[last - 1];
        final double ay = this.y[last - 1];
        final double dx = this.x[last] - ax;
        final double dy = this.y[last] - ay;
        for (int i = 1; i < last - 1; i++) {
            final double ex = this.x[i] - this.x[i - 1];
            final double ey = this.y[i] - this.y[i - 1];
            final double divisor = dx * ey - dy * ex;
            if (divisor == 0) {
                continue;
            }
            final double ux = this.x[i - 1] - ax;
            final double uy = this.y[i - 1] - ay;
            final double t = (ux * ey - uy * ex) / divisor;
            final double u = (ux * dy - uy * dx) / divisor;
            if (t >= 0 && t <= 1 && u >= 0 && u <= 1) {
                this.@hitX = ax + t * dx;
                this.@hitY = ay + t * dy;
                return true;
            }
        }
        return false;
    }

    @groovy.transform.PackageScope boolean intersects(final GDMarchingField field, final double x, final double y) {
        for (int i = 0; i <= this.count; i++) {
            final double px = i == this.count ? x : this.x[i];
            final double py = i == this.count ? y : this.y[i];
            if (field.contains(px, py)) {
                this.@hitX = px;
                this.@hitY = py;
                return true;
            }
        }
        return false;
    }

    @groovy.transform.PackageScope void deposit(final GDMarchingField field) {
        for (int i = 1; i < this.count; i++) {
            field.stroke(this.x[i - 1], this.y[i - 1], this.x[i], this.y[i], 10, 1.5d, false);
        }
    }

    @groovy.transform.PackageScope void display(final GDGameLayer layer, final double x, final double y) {
        if (!(layer.@primitiveDrawing instanceof GDPrimitiveDrawing)) {
            return;
        }
        final GDPrimitiveDrawing painter = ((GDPrimitiveDrawing) layer.@primitiveDrawing);
        painter.clearShapes();
        if (!this.drawing) {
            return;
        }
        for (int i = 1; i <= this.count; i++) {
            final double px = i == this.count ? x : this.x[i];
            final double py = i == this.count ? y : this.y[i];
            painter.draw(false, ((int) this.x[i - 1]) - layer.getXP(), ((int) this.y[i - 1]) - layer.getYP(), ((int) px) - layer.getXP(), ((int) py) - layer.getYP(), 4);
        }
    }

}


