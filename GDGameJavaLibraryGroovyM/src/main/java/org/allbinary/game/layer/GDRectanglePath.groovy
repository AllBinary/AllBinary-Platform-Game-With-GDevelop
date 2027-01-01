/* Generated Code Do Not Modify */
package org.allbinary.game.layer;


/** Clockwise phase follows the four edge durations, with a movable origin. */
@groovy.transform.CompileStatic
public final class GDRectanglePath {
    public static final GDRectanglePath EMPTY = new GDRectanglePath();

    private double left;

    private double right;

    private double top;

    private double bottom;

    private double horizontal;

    private double vertical;

    private double progress;

    private String easing = '';

    private int previousX;

    private int previousY;

    private boolean clockwise;

    private GDRectanglePath() {
    }

    public GDRectanglePath(final GDGameLayer layer, final double width, final double height, final double horizontal, final double vertical, final boolean clockwise, final String corner, final String easing) {
        this.@previousX = layer.getXP();
        this.@previousY = layer.getYP();
        this.@left = this.previousX - (corner.contains('right') ? width : 0);
        this.@top = this.previousY - (corner.startsWith('Bottom') ? height : 0);
        this.@right = this.left + width;
        this.@bottom = this.top + height;
        this.@horizontal = Math.max(0.001d, horizontal);
        this.@vertical = Math.max(0.001d, vertical);
        this.@clockwise = clockwise;
        this.@easing = easing;
        this.corner(corner);
    }

    private double duration() {
        return 2 * (this.horizontal + this.vertical);
    }

    public void nearestCorner(final double x, final double y) {
        final boolean rightSide = Math.abs(this.right - x) < Math.abs(this.left - x);
        final boolean bottomSide = Math.abs(this.bottom - y) < Math.abs(this.top - y);
        if (bottomSide) {
            this.corner(rightSide ? 'Bottom-right corner' : 'Bottom-left corner');
        } else {
            this.corner(rightSide ? 'Top-right corner' : 'Top-left corner');
        }
    }

    public void corner(final String corner) {
        switch (corner) {
            case 'Top-right corner':
                this.@progress = this.horizontal / this.duration();
                break;
            case 'Bottom-right corner':
                this.@progress = 0.5d;
                break;
            case 'Bottom-left corner':
                this.@progress = 0.5d + this.horizontal / this.duration();
                break;
            default:
                this.@progress = 0;
        }
    }

    private int edge() {
        final double t = this.progress * this.duration();
        if (t < this.horizontal) {
            return 0;
        }
        if (t < this.horizontal + this.vertical) {
            return 1;
        }
        if (t < 2 * this.horizontal + this.vertical) {
            return 2;
        }
        return 3;
    }

    public boolean matches(final String condition) {
        final int edge = this.edge();
        final int moving = (edge + (this.clockwise ? 0 : 2)) % 4;
        switch (condition) {
            case 'IsMovingClockwise':
                return this.clockwise;
            case 'IsMovingRight':
                return moving == 0;
            case 'IsMovingDown':
                return moving == 1;
            case 'IsMovingLeft':
                return moving == 2;
            case 'IsMovingUp':
                return moving == 3;
            case 'IsOnTop':
                return edge == 0;
            case 'IsOnRight':
                return edge == 1;
            case 'IsOnBottom':
                return edge == 2;
            case 'IsOnLeft':
                return edge == 3;
            default:
                throw new IllegalArgumentException(condition);
        }
    }

    public double value(final String property) {
        switch (property) {
            case 'HorizontalEdgeDuration':
                return this.horizontal;
            case 'VerticalEdgeDuration':
                return this.vertical;
            case 'Left':
                return this.left;
            case 'Right':
                return this.right;
            case 'Top':
                return this.top;
            case 'Bottom':
                return this.bottom;
            case 'Width':
                return this.right - this.left;
            case 'Height':
                return this.bottom - this.top;
            case 'LoopDuration':
                return this.duration();
            case 'CurrentTime':
                return this.progress * this.duration();
            default:
                throw new IllegalArgumentException(property);
        }
    }

    public void toggle() {
        this.@clockwise = !this.clockwise;
    }

    public void set(final String property, final double value) {
        switch (property) {
            case 'SetLeft':
                this.@left = value;
                break;
            case 'SetRight':
                this.@right = value;
                break;
            case 'SetTop':
                this.@top = value;
                break;
            case 'SetBottom':
                this.@bottom = value;
                break;
            case 'SetHorizontalEdgeDuration':
                this.@horizontal = Math.max(0.001d, value);
                break;
            case 'SetVerticalEdgeDuration':
                this.@vertical = Math.max(0.001d, value);
                break;
            default:
                throw new IllegalArgumentException(property);
        }
    }

    private double ease(final double t) {
        if ('easeInOutSine'.equals(this.easing)) {
            return (1 - Math.cos(Math.PI * t)) * 0.5d;
        }
        if ('easeInOutBack'.equals(this.easing)) {
            final double s = 1.70158d * 1.525d;
            final double x = t < 0.5d ? 2 * t : 2 * t - 2;
            return t < 0.5d ? x * x * ((s + 1) * x - s) / 2 : (x * x * ((s + 1) * x + s) + 2) / 2;
        }
        if ('easeInOutQuad'.equals(this.easing)) {
            return t < 0.5d ? 2 * t * t : 1 - 2 * (1 - t) * (1 - t);
        }
        return t;
    }

    public void step(final GDGameLayer layer, final long millis) throws Exception {
        if (this === GDRectanglePath.EMPTY) {
            return;
        }
        final int dx = layer.getXP() - this.previousX;
        final int dy = layer.getYP() - this.previousY;
        this.@left += dx;
        this.@right += dx;
        this.@top += dy;
        this.@bottom += dy;
        final double time = this.duration() * this.progress;
        final int edge = this.edge();
        double x = this.left;
        double y = this.top;
        final double width = this.right - this.left;
        final double height = this.bottom - this.top;
        jSwitchN84360: {
            final int jSwitchValueN84360 = edge;
            int jSwitchIndexN84360 = 4;
            if (jSwitchValueN84360 == 0) { jSwitchIndexN84360 = 0; } else if (jSwitchValueN84360 == 1) { jSwitchIndexN84360 = 1; } else if (jSwitchValueN84360 == 2) { jSwitchIndexN84360 = 2; } else if (jSwitchValueN84360 == 3) { jSwitchIndexN84360 = 3; }
            if (jSwitchIndexN84360 <= 0) {
                x += width * this.ease(time / this.horizontal);
                break jSwitchN84360;
            }
            if (jSwitchIndexN84360 <= 1) {
                x = this.right;
                y += height * this.ease((time - this.horizontal) / this.vertical);
                break jSwitchN84360;
            }
            if (jSwitchIndexN84360 <= 2) {
                y = this.bottom;
                x = this.right - width * this.ease((time - this.horizontal - this.vertical) / this.horizontal);
                break jSwitchN84360;
            }
            if (jSwitchIndexN84360 <= 3) {
                y = this.bottom - height * this.ease((time - 2 * this.horizontal - this.vertical) / this.vertical);
                break jSwitchN84360;
            }
            if (jSwitchIndexN84360 <= 4) {
                throw new IllegalStateException();
            }
        }
        this.@previousX = ((int) Math.round(x));
        this.@previousY = ((int) Math.round(y));
        layer.@gdObject.setX(this.previousX);
        layer.@gdObject.setY(this.previousY);
        layer.updatePosition();
        this.@progress += (this.clockwise ? 1 : -1) * millis / (1000 * this.duration());
        this.@progress -= Math.floor(this.progress);
    }

}


