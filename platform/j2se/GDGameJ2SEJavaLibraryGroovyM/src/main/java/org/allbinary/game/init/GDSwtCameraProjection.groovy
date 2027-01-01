/* Generated Code Do Not Modify */
package org.allbinary.game.init;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.allbinary.game.layer.GDCameraProjection;
import org.allbinary.game.layout.GDUtil;
import org.eclipse.swt.graphics.Transform;
import org.eclipse.swt.graphics.ImageData;
import org.microemu.device.swt.SwtMutableImage;
import org.eclipse.swt.widgets.Display;
import org.microemu.device.swt.SwtDisplayGraphics;

@groovy.transform.CompileStatic
public final class GDSwtCameraProjection extends GDCameraProjection {
    @Override
    public boolean readFrame(final Graphics graphics, final int[] pixels, final int width, final int height) {
        if (!(graphics instanceof SwtDisplayGraphics)) {
            return false;
        }
        final SwtDisplayGraphics display = ((SwtDisplayGraphics) graphics);
        if (!(display.getImage() instanceof SwtMutableImage)) {
            return false;
        }
        final SwtMutableImage image = ((SwtMutableImage) display.getImage());
        if (image.getWidth() < width || image.getHeight() < height) {
            return false;
        }
        // javax.microedition.lcdui.Image and org.eclipse.swt.graphics.Image share the simple name Image.
        final ImageData data = (((org.eclipse.swt.graphics.Image) image.getImage())).getImageData();
        if (!data.@palette.@isDirect) {
            return false;
        }
        for (int y = 0; y < height; y++) {
            data.getPixels(0, y, width, pixels, y * width);
        }
        final int red = data.@palette.@redMask;
        final int green = data.@palette.@greenMask;
        final int blue = data.@palette.@blueMask;
        if (red != 0xff0000 || green != 0xff00 || blue != 0xff) {
            final int r = Integer.numberOfTrailingZeros(red);
            final int g = Integer.numberOfTrailingZeros(green);
            final int b = Integer.numberOfTrailingZeros(blue);
            for (int i = 0; i < width * height; i++) {
                final int pixel = pixels[i];
                pixels[i] = (((pixel & red) >>> r) << 16) | (((pixel & green) >>> g) << 8) | ((pixel & blue) >>> b);
            }
        }
        return true;
    }

    @Override
    public boolean viewport(final Graphics graphics, final int x, final int y, final float scaleX, final float scaleY) {
        if (!(graphics instanceof SwtDisplayGraphics)) {
            return false;
        }
        final Transform transform = new Transform(Display.getDefault());
        try {
            transform.setElements(scaleX, 0, 0, scaleY, x, y);
            (((SwtDisplayGraphics) graphics)).@g.setTransform(transform);
        } finally {
            transform.dispose();
        }
        return true;
    }

    @Override
    public boolean supportsSliderRotation() {
        return true;
    }

    @Override
    public void rotateSlider(final Graphics graphics, final double zoom, final int angle, final int centerX, final int centerY) {
        if (!(graphics instanceof SwtDisplayGraphics)) {
            return;
        }
        final Transform matrix = new Transform(Display.getDefault());
        try {
            final SwtDisplayGraphics swt = ((SwtDisplayGraphics) graphics);
            final GDUtil util = GDUtil.getInstance();
            final float scale = ((float) zoom);
            matrix.setElements(scale, 0, 0, scale, ((float) (((float) (util.SceneWindowWidth() * (((float) (1 - scale))))) / 2)), ((float) (((float) (util.SceneWindowHeight() * (((float) (1 - scale))))) / 2)));
            matrix.translate(centerX, centerY);
            matrix.rotate(angle);
            matrix.translate(-centerX, -centerY);
            swt.@g.setTransform(matrix);
        } finally {
            matrix.dispose();
        }
    }

    @Override
    public boolean supportsWidthScale() {
        return true;
    }

    private static final class WidthGraphics extends SwtDisplayGraphics {
        private final float scale;

        private final int origin;

        WidthGraphics(final SwtDisplayGraphics graphics, final float scale, final int origin) {
            super(graphics.@g, graphics.getImage());
            this.@scale = scale;
            this.@origin = origin;
        }

        @Override
        public void drawImage(final Image image, final int x, final int y, final int anchor) {
            final int sourceWidth = image.getWidth();
            final int height = image.getHeight();
            final int width = Math.round(((float) (sourceWidth * this.scale)));
            if (width <= 0) {
                return;
            }
            final int left = this.origin + Math.round(((float) ((x - this.origin) * this.scale)));
            final int dx = (anchor & Graphics.RIGHT) != 0 ? width : (anchor & Graphics.HCENTER) != 0 ? Math.divideExact(width, 2) : 0;
            final int dy = (anchor & Graphics.BOTTOM) != 0 ? height : (anchor & Graphics.VCENTER) != 0 ? Math.divideExact(height, 2) : 0;
            // javax.microedition.lcdui.Image wraps an org.eclipse.swt.graphics.Image.
            this.@g.drawImage(((org.eclipse.swt.graphics.Image) image.getImage()), 0, 0, sourceWidth, height, left - dx, y - dy, width, height);
        }

    }

    @Override
    public Graphics scaleWidth(final Graphics graphics, final float widthScale, final int originX) {
        if (!(graphics instanceof SwtDisplayGraphics)) {
            return graphics;
        }
        return new WidthGraphics(((SwtDisplayGraphics) graphics), widthScale, originX);
    }

    @Override
    public void reflect(final Graphics graphics, final double zoom, final int y, final int height) {
        if (!(graphics instanceof SwtDisplayGraphics)) {
            return;
        }
        final Transform matrix = new Transform(Display.getDefault());
        try {
            final GDUtil util = GDUtil.getInstance();
            final float scale = ((float) zoom);
            matrix.setElements(scale, 0, 0, -scale, ((float) (((float) (util.SceneWindowWidth() * (((float) (1 - scale))))) / 2)), ((float) (((float) (((float) (util.SceneWindowHeight() * (((float) (1 - scale))))) / 2)) + ((float) ((2 * y + height) * scale)))));
            (((SwtDisplayGraphics) graphics)).@g.setTransform(matrix);
        } finally {
            matrix.dispose();
        }
    }

    @Override
    public void transform(final Graphics graphics, final double zoom) {
        if (!(graphics instanceof SwtDisplayGraphics)) {
            return;
        }
        final Transform matrix = new Transform(Display.getDefault());
        try {
            final GDUtil util = GDUtil.getInstance();
            final float scale = ((float) zoom);
            matrix.setElements(scale, 0, 0, scale, ((float) (((float) (util.SceneWindowWidth() * (((float) (1 - scale))))) / 2)), ((float) (((float) (util.SceneWindowHeight() * (((float) (1 - scale))))) / 2)));
            (((SwtDisplayGraphics) graphics)).@g.setTransform(matrix);
        } finally {
            matrix.dispose();
        }
    }

}


