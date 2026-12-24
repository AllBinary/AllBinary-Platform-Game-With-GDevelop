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

    public void transform(final Graphics graphics, final double zoom) {
    }
}
