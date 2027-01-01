// Generated Code Do Not Modify
module org_allbinary_game_layer_GDCameraProjection;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_GDGameLayer;

class GDCameraProjection : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    private static __gshared GDCameraProjection jcell_instance;
    private static ref GDCameraProjection instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDCameraProjection();
}
    

    static GDCameraProjection getInstance()
    {
        return GDCameraProjection.instance;
    }
    

    static void install(GDCameraProjection projection)
    {
        GDCameraProjection.instance = projection;
    }
    

    void prepareSprite(IndexedAnimation animation)
    {
    }
    

    float beginOpacity(Graphics graphics, float fraction)
    {
        return 1.0f;
    }
    

    void endOpacity(Graphics graphics, float previous)
    {
    }
    

    void textBackdrop(GDGameLayer layer, string resource)
    {
    }
    

    void labelButtons(BasicArrayList buttons)
    {
    }
    

    Graphics beginLighting(Graphics graphics)
    {
        return graphics;
    }
    

    void finishLighting(Graphics screen, Graphics scene)
    {
    }
    

    void publishFrame(Graphics scene)
    {
    }
    

    bool readFrame(Graphics graphics, int[] pixels, int width, int height)
    {
        return false;
    }
    

    int clipViewport(Graphics graphics, int x, int y, int width, int height)
    {
        graphics.clipRect(x, y, width, height);
        return 0;
    }
    

    void restoreViewport(Graphics graphics, int saved, int x, int y, int width, int height)
    {
        graphics.setClip(x, y, width, height);
    }
    

    bool viewport(Graphics graphics, int x, int y, float scaleX, float scaleY)
    {
        return false;
    }
    

    bool supportsSliderRotation()
    {
        return false;
    }
    

    void rotateSlider(Graphics graphics, double zoom, int angle, int centerX, int centerY)
    {
    }
    

    bool supportsWidthScale()
    {
        return false;
    }
    

    Graphics scaleWidth(Graphics graphics, float widthScale, int originX)
    {
        return graphics;
    }
    

    void reflect(Graphics graphics, double zoom, int y, int height)
    {
        this.transform(graphics, zoom);
    }
    

    void transform(Graphics graphics, double zoom)
    {
    }
}

