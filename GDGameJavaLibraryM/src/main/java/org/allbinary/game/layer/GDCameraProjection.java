package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;

public class GDCameraProjection {
    private static GDCameraProjection instance = new GDCameraProjection();

    public static GDCameraProjection getInstance() {
        return GDCameraProjection.instance;
    }

    public static void install(final GDCameraProjection projection) {
        GDCameraProjection.instance = projection;
    }

    public boolean readFrame(final Graphics graphics, final int[] pixels, final int width, final int height) {
        return false;
    }

    public boolean viewport(final Graphics graphics,final int x,final int y,final float scaleX,final float scaleY) {
        return false;
    }

    public boolean supportsSliderRotation() {
        return false;
    }

    public void rotateSlider(final Graphics graphics, final double zoom, final int angle, final int centerX, final int centerY) {
    }

    public boolean supportsWidthScale() {
        return false;
    }

    public Graphics scaleWidth(final Graphics graphics, final float widthScale, final int originX) {
        return graphics;
    }

    public void reflect(final Graphics graphics, final double zoom, final int y, final int height) {
        this.transform(graphics,zoom);
    }

    public void transform(final Graphics graphics, final double zoom) {
    }
}
