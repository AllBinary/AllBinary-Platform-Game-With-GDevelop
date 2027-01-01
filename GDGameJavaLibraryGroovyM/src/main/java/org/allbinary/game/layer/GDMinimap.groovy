/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import java.util.ArrayList;
import java.util.Arrays;
import javax.microedition.lcdui.Graphics;
import org.allbinary.util.BasicArrayList;

/** Projects live layer positions into a fixed map or a player-relative radar. */
@groovy.transform.CompileStatic
public final class GDMinimap {
    public static final GDMinimap NONE = new GDMinimap();

    private final ArrayList<int[]> dots = new ArrayList<>();

    private int[] pixels = new int[0];

    private int used;

    private int count;

    private int width;

    private int height;

    private int shiftX;

    private int shiftY;

    private boolean follow;

    private boolean round;

    private boolean rotate;

    private double sweep;

    private double speed;

    private double focusX;

    private double focusY;

    private double angle;

    private double radiusX;

    private double radiusY;

    private double scaleX;

    private double scaleY;

    @groovy.transform.PackageScope void begin(final GDGameLayer map, final boolean follow, final boolean round, final boolean rotate, final double padding, final double range, final double speed, final double left, final double top, final double areaWidth, final double areaHeight, final int shiftX, final int shiftY, final long elapsed) {
        this.@used = 0;
        this.@width = map.@gdObject.@width;
        this.@height = map.@gdObject.@height;
        this.@shiftX = shiftX;
        this.@shiftY = shiftY;
        this.@follow = follow;
        this.@round = round;
        this.@rotate = rotate;
        this.@speed = speed;
        this.@sweep = (this.sweep + elapsed * speed * 0.001d) % 360;
        this.@focusX = left + areaWidth / 2;
        this.@focusY = top + areaHeight / 2;
        this.@angle = 0;
        this.@radiusX = Math.max(1, this.width / 2.0d - padding);
        this.@radiusY = Math.max(1, this.height / 2.0d - padding);
        this.@scaleX = this.radiusX / Math.max(1, follow ? range : areaWidth / 2);
        this.@scaleY = this.radiusY / Math.max(1, follow ? range : areaHeight / 2);
    }

    public void focus(final BasicArrayList candidates) {
        if (!this.follow || candidates.size() == 0) {
            return;
        }
        final GDGameLayer target = ((GDGameLayer) candidates.get(0));
        this.@focusX = target.@gdObject.CenterX() + this.shiftX - target.@viewOriginX;
        this.@focusY = target.@gdObject.CenterY() + this.shiftY - target.@viewOriginY;
        if (this.rotate) {
            this.@angle = -target.@gdObject.Angle();
        }
    }

    public void mark(final BasicArrayList layers, final String color, final String shape, final double size, final boolean edge, final boolean rotateMarker) throws Exception {
        final int rgb = GDRichText.rgb(color);
        final double cos = Math.cos(Math.toRadians(this.angle));
        final double sin = Math.sin(Math.toRadians(this.angle));
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (layer.isDestroyed()) {
                continue;
            }
            final double dx = layer.@gdObject.CenterX() + this.shiftX - layer.@viewOriginX - this.focusX;
            final double dy = layer.@gdObject.CenterY() + this.shiftY - layer.@viewOriginY - this.focusY;
            double x = (dx * cos - dy * sin) * this.scaleX;
            double y = (dy * cos + dx * sin) * this.scaleY;
            final double distance = this.round ? Math.hypot(x / this.radiusX, y / this.radiusY) : Math.max(Math.abs(x / this.radiusX), Math.abs(y / this.radiusY));
            if (distance > 1) {
                if (!edge) {
                    continue;
                }
                x /= distance;
                y /= distance;
            }
            if (this.used == this.dots.size()) {
                this.dots.add(new int[6]);
            }
            final int[] dot = this.dots.get(this.used++);
            dot[0] = ((int) Math.round(x));
            dot[1] = ((int) Math.round(y));
            dot[2] = rgb;
            dot[3] = Math.max(1, ((int) Math.round(size / 2)));
            dot[4] = 'Square'.equals(shape) ? 4 : 'Triangle'.equals(shape) ? 3 : 'Star'.equals(shape) ? 10 : 'Diamond'.equals(shape) ? 8 : 0;
            dot[5] = ((int) this.angle) + (rotateMarker ? layer.@gdObject.Angle() : 0);
        }
    }

    public void finish() {
        this.@count = this.used;
    }

    private void line(final int x1, final int y1, final int x2, final int y2, final int rgb) {
        final int length = Math.max(1, Math.max(Math.abs(x2 - x1), Math.abs(y2 - y1)));
        for (int i = 0; i <= length; i++) {
            final int x = x1 + Math.round(((float) (((float) ((x2 - x1) * ((float) i))) / length)));
            final int y = y1 + Math.round(((float) (((float) ((y2 - y1) * ((float) i))) / length)));
            if (x >= 0 && x < this.width && y >= 0 && y < this.height) {
                this.pixels[y * this.width + x] = ((int) 0xff000000L) | rgb;
            }
        }
    }

    @groovy.transform.PackageScope void paint(final Graphics graphics, final int left, final int top) {
        if (this.width <= 0 || this.height <= 0) {
            return;
        }
        if (this.pixels.length != this.width * this.height) {
            this.@pixels = new int[this.width * this.height];
        } else {
            Arrays.fill(this.pixels, 0);
        }
        final int cx = Math.divideExact(this.width, 2);
        final int cy = Math.divideExact(this.height, 2);
        if (this.speed != 0) {
            this.line(cx, cy, cx + ((int) (this.radiusX * Math.cos(Math.toRadians(this.sweep)))), cy + ((int) (this.radiusY * Math.sin(Math.toRadians(this.sweep)))), 0x55bb99);
        }
        for (int i = 0; i < this.count; i++) {
            final int[] dot = this.dots.get(i);
            final int x = cx + dot[0];
            final int y = cy + dot[1];
            final int r = dot[3];
            if (dot[4] == 0 || dot[4] == 4) {
                for (int row = -r; row <= r; row++) {
                    final int extent = dot[4] == 4 ? r : ((int) Math.sqrt(r * r - row * row));
                    this.line(x - extent, y + row, x + extent, y + row, dot[2]);
                }
            } else {
                final int sides = dot[4] == 8 ? 4 : dot[4];
                int previousX = x;
                int previousY = y;
                for (int point = 0; point <= sides; point++) {
                    final double angle = Math.toRadians(dot[5] + point * 360.0d / sides);
                    final int radius = sides == 10 && point % 2 == 1 ? Math.divideExact(r, 2) : r;
                    final int nextX = x + ((int) Math.round(radius * Math.cos(angle)));
                    final int nextY = y + ((int) Math.round(radius * Math.sin(angle)));
                    if (point > 0) {
                        this.line(previousX, previousY, nextX, nextY, dot[2]);
                    }
                    previousX = nextX;
                    previousY = nextY;
                }
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width, left, top, this.width, this.height, true);
    }

}


