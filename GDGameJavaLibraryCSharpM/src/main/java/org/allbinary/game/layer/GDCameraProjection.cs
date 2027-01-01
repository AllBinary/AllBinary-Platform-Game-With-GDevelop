// Generated Code Do Not Modify

using System;
using System.Linq;
using Graphics = javax.microedition.lcdui.Graphics;
using IndexedAnimation = org.allbinary.animation.IndexedAnimation;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.layer;

public class GDCameraProjection
{
    private static GDCameraProjection instance = new GDCameraProjection();
    public static GDCameraProjection getInstance()
    {
        return GDCameraProjection.instance;
    }

    public static void install(GDCameraProjection projection)
    {
        GDCameraProjection.instance = projection;
    }

    public virtual void prepareSprite(IndexedAnimation animation)
    {
    }

    public virtual float beginOpacity(Graphics graphics, float fraction)
    {
        return 1.0f;
    }

    public virtual void endOpacity(Graphics graphics, float previous)
    {
    }

    // throws Exception
    public virtual void textBackdrop(GDGameLayer layer, string resource)
    {
    }

    public virtual void labelButtons(BasicArrayList buttons)
    {
    }

    public virtual Graphics beginLighting(Graphics graphics)
    {
        return graphics;
    }

    public virtual void finishLighting(Graphics screen, Graphics scene)
    {
    }

    public virtual void publishFrame(Graphics scene)
    {
    }

    public virtual bool readFrame(Graphics graphics, int[] pixels, int width, int height)
    {
        return false;
    }

    public virtual int clipViewport(Graphics graphics, int x, int y, int width, int height)
    {
        graphics.clipRect(x, y, width, height);
        return 0;
    }

    public virtual void restoreViewport(Graphics graphics, int saved, int x, int y, int width, int height)
    {
        graphics.setClip(x, y, width, height);
    }

    public virtual bool viewport(Graphics graphics, int x, int y, float scaleX, float scaleY)
    {
        return false;
    }

    public virtual bool supportsSliderRotation()
    {
        return false;
    }

    public virtual void rotateSlider(Graphics graphics, double zoom, int angle, int centerX, int centerY)
    {
    }

    public virtual bool supportsWidthScale()
    {
        return false;
    }

    public virtual Graphics scaleWidth(Graphics graphics, float widthScale, int originX)
    {
        return graphics;
    }

    public virtual void reflect(Graphics graphics, double zoom, int y, int height)
    {
        this.transform(graphics, zoom);
    }

    public virtual void transform(Graphics graphics, double zoom)
    {
    }

}

