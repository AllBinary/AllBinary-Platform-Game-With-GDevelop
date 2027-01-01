// Generated Code Do Not Modify
module org_allbinary_game_init_GDSwtCameraProjection;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_layer_GDCameraProjection;
static import org_allbinary_game_layout_GDUtil;
static import org_eclipse_swt_graphics_Transform;
static import org_eclipse_swt_graphics_ImageData;
static import org_microemu_device_swt_SwtMutableImage;
static import org_eclipse_swt_widgets_Display;
static import org_microemu_device_swt_SwtDisplayGraphics;

final class GDSwtCameraProjection : org_allbinary_game_layer_GDCameraProjection.GDCameraProjection
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias GDCameraProjection = org_allbinary_game_layer_GDCameraProjection.GDCameraProjection;
    alias GDUtil = org_allbinary_game_layout_GDUtil.GDUtil;
    alias Transform = org_eclipse_swt_graphics_Transform.Transform;
    alias ImageData = org_eclipse_swt_graphics_ImageData.ImageData;
    alias SwtMutableImage = org_microemu_device_swt_SwtMutableImage.SwtMutableImage;
    alias Display = org_eclipse_swt_widgets_Display.Display;
    alias SwtDisplayGraphics = org_microemu_device_swt_SwtDisplayGraphics.SwtDisplayGraphics;
    static if (__traits(hasMember, org_allbinary_game_layer_GDCameraProjection.GDCameraProjection, "readFrame") && __traits(getOverloads, org_allbinary_game_layer_GDCameraProjection.GDCameraProjection, "readFrame").length > 0) alias readFrame = org_allbinary_game_layer_GDCameraProjection.GDCameraProjection.readFrame;
    static if (__traits(hasMember, org_allbinary_game_layer_GDCameraProjection.GDCameraProjection, "viewport") && __traits(getOverloads, org_allbinary_game_layer_GDCameraProjection.GDCameraProjection, "viewport").length > 0) alias viewport = org_allbinary_game_layer_GDCameraProjection.GDCameraProjection.viewport;
    static if (__traits(hasMember, org_allbinary_game_layer_GDCameraProjection.GDCameraProjection, "supportsSliderRotation") && __traits(getOverloads, org_allbinary_game_layer_GDCameraProjection.GDCameraProjection, "supportsSliderRotation").length > 0) alias supportsSliderRotation = org_allbinary_game_layer_GDCameraProjection.GDCameraProjection.supportsSliderRotation;
    static if (__traits(hasMember, org_allbinary_game_layer_GDCameraProjection.GDCameraProjection, "rotateSlider") && __traits(getOverloads, org_allbinary_game_layer_GDCameraProjection.GDCameraProjection, "rotateSlider").length > 0) alias rotateSlider = org_allbinary_game_layer_GDCameraProjection.GDCameraProjection.rotateSlider;
    static if (__traits(hasMember, org_allbinary_game_layer_GDCameraProjection.GDCameraProjection, "supportsWidthScale") && __traits(getOverloads, org_allbinary_game_layer_GDCameraProjection.GDCameraProjection, "supportsWidthScale").length > 0) alias supportsWidthScale = org_allbinary_game_layer_GDCameraProjection.GDCameraProjection.supportsWidthScale;
    static if (__traits(hasMember, org_allbinary_game_layer_GDCameraProjection.GDCameraProjection, "scaleWidth") && __traits(getOverloads, org_allbinary_game_layer_GDCameraProjection.GDCameraProjection, "scaleWidth").length > 0) alias scaleWidth = org_allbinary_game_layer_GDCameraProjection.GDCameraProjection.scaleWidth;
    static if (__traits(hasMember, org_allbinary_game_layer_GDCameraProjection.GDCameraProjection, "reflect") && __traits(getOverloads, org_allbinary_game_layer_GDCameraProjection.GDCameraProjection, "reflect").length > 0) alias reflect = org_allbinary_game_layer_GDCameraProjection.GDCameraProjection.reflect;
    static if (__traits(hasMember, org_allbinary_game_layer_GDCameraProjection.GDCameraProjection, "transform") && __traits(getOverloads, org_allbinary_game_layer_GDCameraProjection.GDCameraProjection, "transform").length > 0) alias transform = org_allbinary_game_layer_GDCameraProjection.GDCameraProjection.transform;
    

    override bool readFrame(Graphics graphics, int[] pixels, int width, int height)
    {
        if (!((jcast!(SwtDisplayGraphics)(graphics) !is null))) {
            return false;
        }
        SwtDisplayGraphics display = jcast!(SwtDisplayGraphics)(graphics);
        if (!((jcast!(SwtMutableImage)(display.getImage()) !is null))) {
            return false;
        }
        SwtMutableImage image = jcast!(SwtMutableImage)(display.getImage());
        if (image.getWidth() < width || image.getHeight() < height) {
            return false;
        }
        ImageData data = (jcast!(org_eclipse_swt_graphics_Image.Image)(image.getImage())).getImageData();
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
            int r = Integer.numberOfTrailingZeros(red);
            int g = Integer.numberOfTrailingZeros(green);
            int b = Integer.numberOfTrailingZeros(blue);
            for (int i = 0; i < width * height; i++) {
                int pixel = pixels[i];
                pixels[i] = ((jushr((pixel & red), r)) << 16) | ((jushr((pixel & green), g)) << 8) | (jushr((pixel & blue), b));
            }
        }
        return true;
    }
    

    override bool viewport(Graphics graphics, int x, int y, float scaleX, float scaleY)
    {
        if (!((jcast!(SwtDisplayGraphics)(graphics) !is null))) {
            return false;
        }
        Transform transform = new Transform(Display.getDefault());
        { bool jthrown0; void jfinally0() {
            transform.dispose();
        }
        try {
            transform.setElements(scaleX, 0, 0, scaleY, x, y);
            (jcast!(SwtDisplayGraphics)(graphics)).g.setTransform(transform);
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
        return true;
    }
    

    override bool supportsSliderRotation()
    {
        return true;
    }
    

    override void rotateSlider(Graphics graphics, double zoom, int angle, int centerX, int centerY)
    {
        if (!((jcast!(SwtDisplayGraphics)(graphics) !is null))) {
            return;
        }
        Transform matrix = new Transform(Display.getDefault());
        { bool jthrown0; void jfinally0() {
            matrix.dispose();
        }
        try {
            SwtDisplayGraphics swt = jcast!(SwtDisplayGraphics)(graphics);
            GDUtil util = GDUtil.getInstance();
            float scale = cast(float) (zoom);
            matrix.setElements(scale, 0, 0, scale, cast(float) (util.SceneWindowWidth()) * (1.0f - scale) / 2.0f, cast(float) (util.SceneWindowHeight()) * (1.0f - scale) / 2.0f);
            matrix.translate(centerX, centerY);
            matrix.rotate(angle);
            matrix.translate(-centerX, -centerY);
            swt.g.setTransform(matrix);
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
    }
    

    override bool supportsWidthScale()
    {
        return true;
    }
    

    override Graphics scaleWidth(Graphics graphics, float widthScale, int originX)
    {
        if (!((jcast!(SwtDisplayGraphics)(graphics) !is null))) {
            return graphics;
        }
        return new GDSwtCameraProjection.WidthGraphics(jcast!(SwtDisplayGraphics)(graphics), widthScale, originX);
    }
    

    override void reflect(Graphics graphics, double zoom, int y, int height)
    {
        if (!((jcast!(SwtDisplayGraphics)(graphics) !is null))) {
            return;
        }
        Transform matrix = new Transform(Display.getDefault());
        { bool jthrown0; void jfinally0() {
            matrix.dispose();
        }
        try {
            GDUtil util = GDUtil.getInstance();
            float scale = cast(float) (zoom);
            matrix.setElements(scale, 0, 0, -scale, cast(float) (util.SceneWindowWidth()) * (1.0f - scale) / 2.0f, cast(float) (util.SceneWindowHeight()) * (1.0f - scale) / 2.0f + cast(float) ((2 * y + height)) * scale);
            (jcast!(SwtDisplayGraphics)(graphics)).g.setTransform(matrix);
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
    }
    

    override void transform(Graphics graphics, double zoom)
    {
        if (!((jcast!(SwtDisplayGraphics)(graphics) !is null))) {
            return;
        }
        Transform matrix = new Transform(Display.getDefault());
        { bool jthrown0; void jfinally0() {
            matrix.dispose();
        }
        try {
            GDUtil util = GDUtil.getInstance();
            float scale = cast(float) (zoom);
            matrix.setElements(scale, 0, 0, scale, cast(float) (util.SceneWindowWidth()) * (1.0f - scale) / 2.0f, cast(float) (util.SceneWindowHeight()) * (1.0f - scale) / 2.0f);
            (jcast!(SwtDisplayGraphics)(graphics)).g.setTransform(matrix);
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
    }

    static final class WidthGraphics : org_microemu_device_swt_SwtDisplayGraphics.SwtDisplayGraphics
    {
        private float scale = 0; alias scale_jfield = scale;
        private int origin; alias origin_jfield = origin;
        static if (__traits(hasMember, org_microemu_device_swt_SwtDisplayGraphics.SwtDisplayGraphics, "drawImage") && __traits(getOverloads, org_microemu_device_swt_SwtDisplayGraphics.SwtDisplayGraphics, "drawImage").length > 0) alias drawImage = org_microemu_device_swt_SwtDisplayGraphics.SwtDisplayGraphics.drawImage;
        

        this(SwtDisplayGraphics graphics, float scale, int origin)
        {
            super(graphics.g, graphics.getImage());
            this.scale = scale;
            this.origin = origin;
        }
        

        override void drawImage(Image image, int x, int y, int anchor)
        {
            int sourceWidth = image.getWidth();
            int height = image.getHeight();
            int width = Math.round(cast(float) (sourceWidth) * this.scale);
            if (width <= 0) {
                return;
            }
            int left = this.origin + Math.round(cast(float) ((x - this.origin)) * this.scale);
            int dx = ((anchor & Graphics.RIGHT) != 0 ? width : ((anchor & Graphics.HCENTER) != 0 ? width / 2 : 0));
            int dy = ((anchor & Graphics.BOTTOM) != 0 ? height : ((anchor & Graphics.VCENTER) != 0 ? height / 2 : 0));
            this.g.drawImage(jcast!(org_eclipse_swt_graphics_Image.Image)(image.getImage()), 0, 0, sourceWidth, height, left - dx, y - dy, width, height);
        }
    }
}

