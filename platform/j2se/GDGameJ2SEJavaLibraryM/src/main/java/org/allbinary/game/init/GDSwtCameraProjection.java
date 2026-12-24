package org.allbinary.game.init;

import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDCameraProjection;
import org.allbinary.game.layout.GDUtil;
import org.eclipse.swt.graphics.Transform;
import org.eclipse.swt.widgets.Display;
import org.microemu.device.swt.SwtDisplayGraphics;

public final class GDSwtCameraProjection extends GDCameraProjection {
    @Override
    public void transform(final Graphics graphics, final double zoom) {
        if (!(graphics instanceof SwtDisplayGraphics)) { return; }
        final Transform matrix = new Transform(Display.getDefault());
        try {
            final GDUtil util = GDUtil.getInstance();
            final float scale = (float)zoom;
            matrix.setElements(scale,0,0,scale,util.SceneWindowWidth()*(1-scale)/2,util.SceneWindowHeight()*(1-scale)/2);
            ((SwtDisplayGraphics)graphics).g.setTransform(matrix);
        } finally {
            matrix.dispose();
        }
    }
}
