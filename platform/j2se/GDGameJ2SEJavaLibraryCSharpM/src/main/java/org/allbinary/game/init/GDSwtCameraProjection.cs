// Generated Code Do Not Modify

using System;
using System.Linq;
using Graphics = javax.microedition.lcdui.Graphics;
using Image = javax.microedition.lcdui.Image;
using GDCameraProjection = org.allbinary.game.layer.GDCameraProjection;
using GDUtil = org.allbinary.game.layout.GDUtil;
using Transform = org.eclipse.swt.graphics.Transform;
using ImageData = org.eclipse.swt.graphics.ImageData;
using SwtMutableImage = org.microemu.device.swt.SwtMutableImage;
using Display = org.eclipse.swt.widgets.Display;
using SwtDisplayGraphics = org.microemu.device.swt.SwtDisplayGraphics;

namespace org.allbinary.game.init;

public class GDSwtCameraProjection : GDCameraProjection
{
    public override bool readFrame(Graphics graphics, int[] pixels, int width, int height)
    {
        if (!(graphics is SwtDisplayGraphics)) {
            return false;
        }
        SwtDisplayGraphics display = ((SwtDisplayGraphics) graphics);
        if (!(display.getImage() is SwtMutableImage)) {
            return false;
        }
        SwtMutableImage image = ((SwtMutableImage) display.getImage());
        if (image.getWidth() < width || image.getHeight() < height) {
            return false;
        }
        ImageData data = (((org.eclipse.swt.graphics.Image) image.getImage())).getImageData();
        if (!data.palette.isDirect) {
            return false;
        }
        for (int y = 0; y < height; y++) {
            data.getPixels(0, y, width, pixels, y * width);
        }
        int red = data.palette.redMask;
        int green = data.palette.greenMask;
        int blue = data.palette.blueMask;
        if (red != 0xff0000 || green != 0xff00 || blue != 0xff) {
            int r = global::System.Numerics.BitOperations.TrailingZeroCount(red);
            int g = global::System.Numerics.BitOperations.TrailingZeroCount(green);
            int b = global::System.Numerics.BitOperations.TrailingZeroCount(blue);
            for (int i = 0; i < width * height; i++) {
                int pixel = pixels[i];
                pixels[i] = (((pixel & red) >>> r) << 16) | (((pixel & green) >>> g) << 8) | ((pixel & blue) >>> b);
            }
        }
        return true;
    }

    public override bool viewport(Graphics graphics, int x, int y, float scaleX, float scaleY)
    {
        if (!(graphics is SwtDisplayGraphics)) {
            return false;
        }
        Transform transform = new Transform(Display.getDefault());
        try {
            transform.setElements(scaleX, 0, 0, scaleY, x, y);
            (((SwtDisplayGraphics) graphics)).g.setTransform(transform);
        } finally {
            transform.dispose();
        }
        return true;
    }

    public override bool supportsSliderRotation()
    {
        return true;
    }

    public override void rotateSlider(Graphics graphics, double zoom, int angle, int centerX, int centerY)
    {
        if (!(graphics is SwtDisplayGraphics)) {
            return;
        }
        Transform matrix = new Transform(Display.getDefault());
        try {
            SwtDisplayGraphics swt = ((SwtDisplayGraphics) graphics);
            GDUtil util = GDUtil.getInstance();
            float scale = ((float) zoom);
            matrix.setElements(scale, 0, 0, scale, util.SceneWindowWidth() * (1f - scale) / 2, util.SceneWindowHeight() * (1f - scale) / 2);
            matrix.translate(centerX, centerY);
            matrix.rotate(angle);
            matrix.translate(-centerX, -centerY);
            swt.g.setTransform(matrix);
        } finally {
            matrix.dispose();
        }
    }

    public override bool supportsWidthScale()
    {
        return true;
    }

    public class WidthGraphics : SwtDisplayGraphics
    {
        internal readonly float scale;
        internal readonly int origin;
        public WidthGraphics(SwtDisplayGraphics graphics, float scale, int origin) : base(graphics.g, graphics.getImage())
        {
            // Constructor invocation emitted in the initializer.
            this.scale = scale;
            this.origin = origin;
        }

        public override void drawImage(Image image, int x, int y, int anchor)
        {
            int sourceWidth = image.getWidth();
            int height = image.getHeight();
            int width = global::java.lang.JavaMath.round(((float) sourceWidth) * this.scale);
            if (width <= 0) {
                return;
            }
            int left = this.origin + global::java.lang.JavaMath.round(((float) (x - this.origin)) * this.scale);
            int dx = ((anchor & Graphics.RIGHT) != 0 ? width : ((anchor & Graphics.HCENTER) != 0 ? width / 2 : 0));
            int dy = ((anchor & Graphics.BOTTOM) != 0 ? height : ((anchor & Graphics.VCENTER) != 0 ? height / 2 : 0));
            this.g.drawImage(((org.eclipse.swt.graphics.Image) image.getImage()), 0, 0, sourceWidth, height, left - dx, y - dy, width, height);
        }

    }
    public override Graphics scaleWidth(Graphics graphics, float widthScale, int originX)
    {
        if (!(graphics is SwtDisplayGraphics)) {
            return graphics;
        }
        return new WidthGraphics(((SwtDisplayGraphics) graphics), widthScale, originX);
    }

    public override void reflect(Graphics graphics, double zoom, int y, int height)
    {
        if (!(graphics is SwtDisplayGraphics)) {
            return;
        }
        Transform matrix = new Transform(Display.getDefault());
        try {
            GDUtil util = GDUtil.getInstance();
            float scale = ((float) zoom);
            matrix.setElements(scale, 0, 0, -scale, util.SceneWindowWidth() * (1f - scale) / 2, util.SceneWindowHeight() * (1f - scale) / 2 + ((float) (2 * y + height)) * scale);
            (((SwtDisplayGraphics) graphics)).g.setTransform(matrix);
        } finally {
            matrix.dispose();
        }
    }

    public override void transform(Graphics graphics, double zoom)
    {
        if (!(graphics is SwtDisplayGraphics)) {
            return;
        }
        Transform matrix = new Transform(Display.getDefault());
        try {
            GDUtil util = GDUtil.getInstance();
            float scale = ((float) zoom);
            matrix.setElements(scale, 0, 0, scale, util.SceneWindowWidth() * (1f - scale) / 2, util.SceneWindowHeight() * (1f - scale) / 2);
            (((SwtDisplayGraphics) graphics)).g.setTransform(matrix);
        } finally {
            matrix.dispose();
        }
    }

}

