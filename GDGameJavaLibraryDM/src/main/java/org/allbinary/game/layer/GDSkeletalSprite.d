// Generated Code Do Not Modify
module org_allbinary_game_layer_GDSkeletalSprite;

import jall;
static import java_util_HashMap;
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_layer_GDWorldImage;
static import org_allbinary_game_layer_GDGameLayer;

//A single optional animation binding per live layer.
class GDSkeletalSprite : JObjectBase
{
    alias HashMap = java_util_HashMap.HashMap;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    private double fractionalMillis = 0; alias fractionalMillis_jfield = fractionalMillis;
    float horizontalAnchor = 0; alias horizontalAnchor_jfield = horizontalAnchor;
    float verticalAnchor = 0; alias verticalAnchor_jfield = verticalAnchor;
    private static __gshared GDSkeletalSprite jcell_EMPTY;
    static ref GDSkeletalSprite EMPTY() { jclinit(); return jcell_EMPTY; }
    private static __gshared HashMap jcell_FACTORIES;
    private static ref HashMap FACTORIES() { jclinit(); return jcell_FACTORIES; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDSkeletalSprite();
    jcell_FACTORIES = new HashMap();
}
    

    int offsetX(int width)
    {
        return Math.round(cast(float) (width) * this.horizontalAnchor);
    }
    

    int offsetY(int height)
    {
        return Math.round(cast(float) (height) * this.verticalAnchor);
    }
    

    final long scaledMillis(long elapsed, float speed)
    {
        if (elapsed <= 0L || speed == 0.0f) {
            return 0L;
        }
        double scaled = this.fractionalMillis + elapsed * Math.abs(cast(double) (speed));
        long whole = jdoubleToLong(scaled);
        this.fractionalMillis = scaled - cast(double) (whole);
        return whole;
    }
    

    static void register(string key, GDSkeletalSprite.Factory factory)
    {
        GDSkeletalSprite.FACTORIES.put(jbox(key), factory);
    }
    

    static void update(GDGameLayer layer, string key, long millis)
    {
        if (layer.skeleton is GDSkeletalSprite.EMPTY) {
            GDSkeletalSprite.Factory factory = jcast!(GDSkeletalSprite.Factory)(GDSkeletalSprite.FACTORIES.get(jbox(key)));
            if (factory is null) {
                throw jthrowable(new JIllegalStateException("Missing skeletal sprite factory " ~ jstr(key)));
            }
            int width = layer.gdObject.width_jfield;
            int height = layer.gdObject.height_jfield;
            if (width <= 0 || height <= 0) {
                return;
            }
            layer.skeleton = factory.create(width, height);
        }
        string clip = layer.gdObject.getAnimationFromIndex(layer.gdObject.animation);
        layer.skeleton.setMixDuration(layer.gdObject.animationMixingDuration);
        int[] pixels = layer.skeleton.advance(clip, (layer.animationPaused ? 0 : layer.skeleton.scaledMillis(millis, layer.gdObject.timeScale)));
        if (cast(int) pixels.length != 0) {
            if (cast(int) layer.worldImage.length == 0) {
                Image first = Image.createRGBImage(pixels, layer.gdObject.width_jfield, layer.gdObject.height_jfield, true);
                layer.worldImage = jtyped(cast(GDWorldImage[])[new GDWorldImage(first)]);
            }
            layer.worldImage[0].setFrame(pixels);
        }
    }
    

    void setMixDuration(float seconds)
    {
    }
    

    int[] advance(string clip, long millis)
    {
        return jnewArray!(int[])(0);
    }

    static class Factory : JObjectBase
    {
        

        GDSkeletalSprite create(int width, int height)
        {
            return GDSkeletalSprite.EMPTY;
        }
    }

    static final class Texture : JObjectBase
    {
        int width; alias width_jfield = width;
        int height; alias height_jfield = height;
        int[] pixels; alias pixels_jfield = pixels;
        

        this(string asset)
        {
            Image source = GDWorldImage.load(asset);
            this.width_jfield = source.getWidth();
            this.height_jfield = source.getHeight();
            this.pixels = jnewArray!(int[])(this.width_jfield * this.height_jfield);
            source.getRGB(this.pixels, 0, this.width_jfield, 0, 0, this.width_jfield, this.height_jfield);
        }
    }
}

