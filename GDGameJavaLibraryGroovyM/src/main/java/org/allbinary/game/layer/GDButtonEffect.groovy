/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

/** State transitions for built-in sprite button effects with a single idle frame. */
@groovy.transform.CompileStatic
public final class GDButtonEffect {
    public static final GDButtonEffect EMPTY = new GDButtonEffect();

    private String mode = '';

    private String state = '';

    private String target = '';

    private String easing = '';

    private long start;

    private long duration;

    private double from;

    private double to;

    private double value;

    private int color = 0xffffff;

    private int fromColor;

    private int toColor;

    private int[] source = new int[0];

    private int[] output = new int[0];

    private int width;

    private int height;

    private int drawWidth;

    private int drawHeight;

    private int thickness;

    private int edge;

    private boolean outlined;

    private int[] outline = new int[0];

    private GDButtonEffect() {
    }

    public GDButtonEffect(final String mode, final String asset, final int thickness, final String outline) throws Exception {
        this.@mode = mode;
        this.@thickness = thickness;
        if (!outline.isEmpty()) {
            this.@edge = GDRichText.rgb(outline);
        }
        if (mode.endsWith('ButtonAnimationName') || mode.endsWith('ButtonAngleTween')) {
            return;
        }
        final Image image = GDWorldImage.load(asset);
        this.@width = image.getWidth();
        this.@height = image.getHeight();
        this.@source = new int[this.width * this.height];
        image.getRGB(this.source, 0, this.width, 0, 0, this.width, this.height);
    }

    public String target() {
        return this.target;
    }

    public double value() {
        return this.value;
    }

    public int color() {
        return this.color;
    }

    private double ease(final double t) {
        if ('easeOutQuad'.equals(this.easing)) {
            return t * (2 - t);
        }
        if ('easeInOutQuad'.equals(this.easing)) {
            return t < 0.5d ? 2 * t * t : 1 - 2 * (1 - t) * (1 - t);
        }
        if ('easeOutBounce'.equals(this.easing)) {
            if (t < 1 / 2.75d) {
                return 7.5625d * t * t;
            }
            final double shift = t < 2 / 2.75d ? 1.5d : t < 2.5d / 2.75d ? 2.25d : 2.625d;
            final double bump = t - shift / 2.75d;
            return 7.5625d * bump * bump + (shift == 1.5d ? 0.75d : shift == 2.25d ? 0.9375d : 0.984375d);
        }
        return t;
    }

    public void update(final GDGameLayer layer, final String next, final String requested, final long now, final String easing, final long millis) throws Exception {
        final boolean changed = !next.equals(this.state);
        if (changed) {
            this.@duration = this.state.isEmpty() ? 0 : millis;
            this.@state = next;
            this.@start = now;
            this.@easing = easing;
            this.@target = requested;
            if (this.mode.endsWith('ButtonAnimationName')) {
                if (!requested.isEmpty() && layer.@gdObject.setAnimation(layer.@gdObject.getAnimation(requested))) {
                    layer.resetAnimation();
                }
                return;
            }
            if (this.mode.endsWith('ButtonColorTintTween')) {
                this.@fromColor = this.color;
                this.@toColor = GDRichText.rgb(requested);
            } else if (!this.mode.endsWith('ButtonObjectEffects')) {
                this.@from = this.value;
                this.@to = Double.parseDouble(requested);
            }
        } else if (this.duration == 0) {
            return;
        }
        final long elapsed = Math.max(0, now - this.start);
        if (elapsed >= this.duration) {
            this.@duration = 0;
        }
        final double progress = this.duration == 0 ? 1 : this.ease(((double) elapsed) / this.duration);
        this.@value = this.from + (this.to - this.from) * progress;
        if (this.mode.endsWith('ButtonAngleTween')) {
            layer.@gdObject.setAngle(((short) Math.round(this.value)), layer);
            return;
        }
        if (this.mode.endsWith('ButtonScaleTween')) {
            layer.@gdObject.@scaleX = ((float) this.value);
            layer.@gdObject.@scaleY = ((float) this.value);
        }
        if (this.mode.endsWith('ButtonColorTintTween')) {
            this.@color = 0;
            for (int shift = 0; shift <= 16; shift += 8) {
                final int a = (this.fromColor >>> shift) & 255;
                final int b = (this.toColor >>> shift) & 255;
                this.@color |= ((int) Math.round(a + (b - a) * progress)) << shift;
            }
        }
        this.rasterize(layer);
    }

    private void rasterize(final GDGameLayer layer) {
        if (this.source.length == 0) {
            return;
        }
        final boolean scale = this.mode.endsWith('ButtonScaleTween');
        this.@drawWidth = Math.max(1, scale ? ((int) Math.round(this.width * this.value)) : layer.@gdObject.@width);
        this.@drawHeight = Math.max(1, scale ? ((int) Math.round(this.height * this.value)) : layer.@gdObject.@height);
        final int count = this.drawWidth * this.drawHeight;
        if (this.output.length < count) {
            this.@output = new int[count];
        }
        final boolean grey = 'BlackAndWhite'.equals(this.target);
        final double brightness = this.mode.endsWith('ButtonObjectEffectTween') ? this.value : 1;
        final double red = (this.color >> 16 & 255) * brightness / 255;
        final double green = (this.color >> 8 & 255) * brightness / 255;
        final double blue = (this.color & 255) * brightness / 255;
        for (int y = 0; y < this.drawHeight; y++) {
            final int row = (Math.divideExact(y * this.height, this.drawHeight)) * this.width;
            for (int x = 0; x < this.drawWidth; x++) {
                final int px = this.source[row + Math.divideExact(x * this.width, this.drawWidth)];
                final int r = Math.min(255, ((int) ((px >> 16 & 255) * red)));
                final int g = Math.min(255, ((int) ((px >> 8 & 255) * green)));
                final int b = Math.min(255, ((int) ((px & 255) * blue)));
                final int rgb = grey ? (Math.divideExact((r * 299 + g * 587 + b * 114), 1000)) * 0x010101 : r << 16 | g << 8 | b;
                this.output[y * this.drawWidth + x] = (px & ((int) 0xff000000L)) | rgb;
            }
        }
        this.@outlined = 'Outline'.equals(this.target);
        if (this.outlined) {
            if (this.outline.length != count) {
                this.@outline = new int[count];
            }
            for (int i = 0; i < count; i++) {
                this.outline[i] = (this.output[i] & ((int) 0xff000000L)) | this.edge;
            }
        }
    }

    public boolean paint(final Graphics graphics, final int x, final int y) {
        if (this.output.length == 0) {
            return false;
        }
        if (this.outlined) {
            for (int step = 0; step < 16; step++) {
                final int dx = ((int) Math.round(this.thickness * Math.cos(step * Math.PI / 8)));
                final int dy = ((int) Math.round(this.thickness * Math.sin(step * Math.PI / 8)));
                graphics.drawRGB(this.outline, 0, this.drawWidth, x + dx, y + dy, this.drawWidth, this.drawHeight, true);
            }
        }
        graphics.drawRGB(this.output, 0, this.drawWidth, x, y, this.drawWidth, this.drawHeight, true);
        return true;
    }

}


