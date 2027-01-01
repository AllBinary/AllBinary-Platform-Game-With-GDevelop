// Generated Code Do Not Modify
// package org.allbinary.game.init

class GDSwtCameraProjection : GDCameraProjection
{

    GDSwtCameraProjection@ jinit_GDSwtCameraProjection()
    {
        this.jinit_GDCameraProjection();
        return this;
    }
    

    bool readFrame(Graphics@ graphics, int[]@ pixels, int width, int height)
    {
        if (!((cast<MicroemuSwtDisplayGraphics>(graphics) !is null))) {
            return false;
        }
        MicroemuSwtDisplayGraphics@ display = cast<MicroemuSwtDisplayGraphics>(graphics);
        if (!((cast<MicroemuSwtMutableImage>(display.getImage()) !is null))) {
            return false;
        }
        MicroemuSwtMutableImage@ image = cast<MicroemuSwtMutableImage>(display.getImage());
        if (image.getWidth() < width || image.getHeight() < height) {
            return false;
        }
        SwtImageData@ data = (cast<SwtImage>(image.getImage())).getImageData();
        if (!data.palette.isDirect) {
            return false;
        }
        for (int y = 0; y < height; y++) {
            data.getPixels(0, y, width, pixels, y * width);
        }
        int red = data.palette.redMask;
        int green = data.palette.greenMask;
        int blue = data.palette.blueMask;
        if (red != int(0xff0000) || green != int(0xff00) || blue != int(0xff)) {
            int r = Integer::numberOfTrailingZeros(red);
            int g = Integer::numberOfTrailingZeros(green);
            int b = Integer::numberOfTrailingZeros(blue);
            for (int i = 0; i < width * height; i++) {
                int pixel = pixels[i];
                pixels[i] = (((pixel & red) >> r) << 16) | (((pixel & green) >> g) << 8) | ((pixel & blue) >> b);
            }
        }
        return true;
    }
    

    bool viewport(Graphics@ graphics, int x, int y, float scaleX, float scaleY)
    {
        if (!((cast<MicroemuSwtDisplayGraphics>(graphics) !is null))) {
            return false;
        }
        SwtTransform@ transform = SwtTransform().jinit_SwtTransform(SwtDisplay::getDefault());
        {
            Throwable@ jfinally0;
            try {
            transform.setElements(scaleX, 0, 0, scaleY, x, y);
            (cast<MicroemuSwtDisplayGraphics>(graphics)).g.setTransform(transform);
            } catch {
                @jfinally0 = jcatch();
            }
            transform.dispose();
            if (jfinally0 !is null) { jthrow(jfinally0); }
        }
        return true;
    }
    

    bool supportsSliderRotation()
    {
        return true;
    }
    

    void rotateSlider(Graphics@ graphics, double zoom, int angle, int centerX, int centerY)
    {
        if (!((cast<MicroemuSwtDisplayGraphics>(graphics) !is null))) {
            return;
        }
        SwtTransform@ matrix = SwtTransform().jinit_SwtTransform(SwtDisplay::getDefault());
        {
            Throwable@ jfinally1;
            try {
            MicroemuSwtDisplayGraphics@ swt = cast<MicroemuSwtDisplayGraphics>(graphics);
            GDUtil@ util = GDUtil::getInstance();
            float scale = float(zoom);
            auto jo1 = float(util.SceneWindowWidth()) * (1.0f - scale) / 2.0f; matrix.setElements(scale, 0, 0, scale, jo1, float(util.SceneWindowHeight()) * (1.0f - scale) / 2.0f);
            matrix.translate(centerX, centerY);
            matrix.rotate(angle);
            matrix.translate(-centerX, -centerY);
            swt.g.setTransform(matrix);
            } catch {
                @jfinally1 = jcatch();
            }
            matrix.dispose();
            if (jfinally1 !is null) { jthrow(jfinally1); }
        }
    }
    

    bool supportsWidthScale()
    {
        return true;
    }
    

    Graphics@ scaleWidth(Graphics@ graphics, float widthScale, int originX)
    {
        if (!((cast<MicroemuSwtDisplayGraphics>(graphics) !is null))) {
            return graphics;
        }
        return GDSwtCameraProjection_WidthGraphics().jinit_GDSwtCameraProjection_WidthGraphics(cast<MicroemuSwtDisplayGraphics>(graphics), widthScale, originX);
    }
    

    void reflect(Graphics@ graphics, double zoom, int y, int height)
    {
        if (!((cast<MicroemuSwtDisplayGraphics>(graphics) !is null))) {
            return;
        }
        SwtTransform@ matrix = SwtTransform().jinit_SwtTransform(SwtDisplay::getDefault());
        {
            Throwable@ jfinally2;
            try {
            GDUtil@ util = GDUtil::getInstance();
            float scale = float(zoom);
            auto jo2 = float(util.SceneWindowWidth()) * (1.0f - scale) / 2.0f; matrix.setElements(scale, 0, 0, -scale, jo2, float(util.SceneWindowHeight()) * (1.0f - scale) / 2.0f + float((2 * y + height)) * scale);
            (cast<MicroemuSwtDisplayGraphics>(graphics)).g.setTransform(matrix);
            } catch {
                @jfinally2 = jcatch();
            }
            matrix.dispose();
            if (jfinally2 !is null) { jthrow(jfinally2); }
        }
    }
    

    void transform(Graphics@ graphics, double zoom)
    {
        if (!((cast<MicroemuSwtDisplayGraphics>(graphics) !is null))) {
            return;
        }
        SwtTransform@ matrix = SwtTransform().jinit_SwtTransform(SwtDisplay::getDefault());
        {
            Throwable@ jfinally3;
            try {
            GDUtil@ util = GDUtil::getInstance();
            float scale = float(zoom);
            auto jo3 = float(util.SceneWindowWidth()) * (1.0f - scale) / 2.0f; matrix.setElements(scale, 0, 0, scale, jo3, float(util.SceneWindowHeight()) * (1.0f - scale) / 2.0f);
            (cast<MicroemuSwtDisplayGraphics>(graphics)).g.setTransform(matrix);
            } catch {
                @jfinally3 = jcatch();
            }
            matrix.dispose();
            if (jfinally3 !is null) { jthrow(jfinally3); }
        }
    }
}

class GDSwtCameraProjection_WidthGraphics : MicroemuSwtDisplayGraphics
{
    float scale_WidthGraphics;
    int origin_WidthGraphics;
        

        GDSwtCameraProjection_WidthGraphics@ jinit_GDSwtCameraProjection_WidthGraphics(MicroemuSwtDisplayGraphics@ graphics, float scale, int origin)
        {
            this.jinit_MicroemuSwtDisplayGraphics(graphics.g, graphics.getImage());
            this.scale_WidthGraphics = scale;
            this.origin_WidthGraphics = origin;
            return this;
        }
        

        void drawImage(Image@ image, int x, int y, int anchor)
        {
            int sourceWidth = image.getWidth();
            int height = image.getHeight();
            int width = Math::round(float(sourceWidth) * this.scale_WidthGraphics);
            if (width <= 0) {
                return;
            }
            int left = this.origin_WidthGraphics + Math::round(float((x - this.origin_WidthGraphics)) * this.scale_WidthGraphics);
            int dx = ((anchor & Graphics::RIGHT) != 0 ? width : ((anchor & Graphics::HCENTER) != 0 ? width / 2 : 0));
            int dy = ((anchor & Graphics::BOTTOM) != 0 ? height : ((anchor & Graphics::VCENTER) != 0 ? height / 2 : 0));
            this.g.drawImage(cast<SwtImage>(image.getImage()), 0, 0, sourceWidth, height, left - dx, y - dy, width, height);
        }
}

