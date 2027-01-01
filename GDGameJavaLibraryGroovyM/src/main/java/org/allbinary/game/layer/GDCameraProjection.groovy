/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;
import org.allbinary.animation.IndexedAnimation;
import org.allbinary.util.BasicArrayList;

@groovy.transform.CompileStatic
public class GDCameraProjection {
    private static GDCameraProjection instance = new GDCameraProjection();

    public static GDCameraProjection getInstance() {
        return GDCameraProjection.instance;
    }

    public static void install(final GDCameraProjection projection) {
        GDCameraProjection.instance = projection;
    }

    public void prepareSprite(final IndexedAnimation animation) {
    }

    public float beginOpacity(final Graphics graphics, final float fraction) {
        return 1.0f;
    }

    public void endOpacity(final Graphics graphics, final float previous) {
    }

    public void textBackdrop(final GDGameLayer layer, final String resource) throws Exception {
    }

    public void labelButtons(final BasicArrayList buttons) {
    }

    public Graphics beginLighting(final Graphics graphics) {
        return graphics;
    }

    public void finishLighting(final Graphics screen, final Graphics scene) {
    }

    public void publishFrame(final Graphics scene) {
    }

    public boolean readFrame(final Graphics graphics, final int[] pixels, final int width, final int height) {
        return false;
    }

    public int clipViewport(final Graphics graphics, final int x, final int y, final int width, final int height) {
        graphics.clipRect(x, y, width, height);
        return 0;
    }

    public void restoreViewport(final Graphics graphics, final int saved, final int x, final int y, final int width, final int height) {
        graphics.setClip(x, y, width, height);
    }

    public boolean viewport(final Graphics graphics, final int x, final int y, final float scaleX, final float scaleY) {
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
        this.transform(graphics, zoom);
    }

    public void transform(final Graphics graphics, final double zoom) {
    }

}


