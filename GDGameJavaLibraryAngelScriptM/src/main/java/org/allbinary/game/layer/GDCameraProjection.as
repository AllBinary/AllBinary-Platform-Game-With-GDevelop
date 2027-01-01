// Generated Code Do Not Modify
// package org.allbinary.game.layer

class GDCameraProjection : JObjectBase
{

    GDCameraProjection@ jinit_GDCameraProjection()
    {
        return this;
    }
    

    void prepareSprite(IndexedAnimation@ animation)
    {
    }
    

    float beginOpacity(Graphics@ graphics, float fraction)
    {
        return 1.0f;
    }
    

    void endOpacity(Graphics@ graphics, float previous)
    {
    }
    

    void textBackdrop(GDGameLayer@ layer, string resource)
    {
    }
    

    void labelButtons(BasicArrayList@ buttons)
    {
    }
    

    Graphics@ beginLighting(Graphics@ graphics)
    {
        return graphics;
    }
    

    void finishLighting(Graphics@ screen, Graphics@ scene)
    {
    }
    

    void publishFrame(Graphics@ scene)
    {
    }
    

    bool readFrame(Graphics@ graphics, int[]@ pixels, int width, int height)
    {
        return false;
    }
    

    int clipViewport(Graphics@ graphics, int x, int y, int width, int height)
    {
        graphics.clipRect(x, y, width, height);
        return 0;
    }
    

    void restoreViewport(Graphics@ graphics, int saved, int x, int y, int width, int height)
    {
        graphics.setClip(x, y, width, height);
    }
    

    bool viewport(Graphics@ graphics, int x, int y, float scaleX, float scaleY)
    {
        return false;
    }
    

    bool supportsSliderRotation()
    {
        return false;
    }
    

    void rotateSlider(Graphics@ graphics, double zoom, int angle, int centerX, int centerY)
    {
    }
    

    bool supportsWidthScale()
    {
        return false;
    }
    

    Graphics@ scaleWidth(Graphics@ graphics, float widthScale, int originX)
    {
        return graphics;
    }
    

    void reflect(Graphics@ graphics, double zoom, int y, int height)
    {
        this.transform(graphics, zoom);
    }
    

    void transform(Graphics@ graphics, double zoom)
    {
    }
}

namespace GDCameraProjection
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDCameraProjection().jinit_GDCameraProjection();
    }

    GDCameraProjection@ jcell_instance;
    GDCameraProjection@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDCameraProjection@ value) property { jclinit(); @jcell_instance = value; }
    

    GDCameraProjection@ getInstance()
    {
        return GDCameraProjection::instance;
    }
    

    void install(GDCameraProjection@ projection)
    {
        @GDCameraProjection::instance = projection;
    }
}

