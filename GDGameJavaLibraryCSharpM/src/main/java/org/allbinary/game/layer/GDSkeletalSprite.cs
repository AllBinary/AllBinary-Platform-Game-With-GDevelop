// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Image = javax.microedition.lcdui.Image;

namespace org.allbinary.game.layer;

// A single optional animation binding per live layer. 
public class GDSkeletalSprite
{
    public static readonly GDSkeletalSprite EMPTY = new GDSkeletalSprite();
    private static readonly HashMap<string, Factory> FACTORIES = new HashMap<string, Factory>();
    private double fractionalMillis = 0.0;
    public float horizontalAnchor = 0f;
    public float verticalAnchor = 0f;
    public int offsetX(int width)
    {
        return global::java.lang.JavaMath.round(((float) width) * this.horizontalAnchor);
    }

    public int offsetY(int height)
    {
        return global::java.lang.JavaMath.round(((float) height) * this.verticalAnchor);
    }

    public long scaledMillis(long elapsed, float speed)
    {
        if (elapsed <= 0L || speed == 0f) {
            return 0L;
        }
        double scaled = this.fractionalMillis + elapsed * JavaOps.abs(((double) speed));
        long whole = ((long) scaled);
        this.fractionalMillis = scaled - ((double) whole);
        return whole;
    }

    public class Factory
    {
        // throws Exception
        public virtual GDSkeletalSprite create(int width, int height)
        {
            return GDSkeletalSprite.EMPTY;
        }

    }
    public class Texture
    {
        public readonly int width;
        public readonly int height;
        public readonly int[] pixels;
        public Texture(string asset)
        {
            Image source = GDWorldImage.load(asset);
            this.width = source.getWidth();
            this.height = source.getHeight();
            this.pixels = new int[this.width * this.height];
            source.getRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height);
        }

    }
    public static void register(string key, Factory factory)
    {
        GDSkeletalSprite.FACTORIES.put(key, factory);
    }

    // throws Exception
    public static void update(GDGameLayer layer, string key, long millis)
    {
        if (layer.skeleton == GDSkeletalSprite.EMPTY) {
            Factory factory = GDSkeletalSprite.FACTORIES.get(key);
            if (factory == null) {
                throw new InvalidOperationException("Missing skeletal sprite factory " + JavaText.of(key));
            }
            int width = layer.gdObject.width;
            int height = layer.gdObject.height;
            if (width <= 0 || height <= 0) {
                return;
            }
            layer.skeleton = factory.create(width, height);
        }
        string clip = layer.gdObject.getAnimationFromIndex(layer.gdObject.animation);
        layer.skeleton.setMixDuration(layer.gdObject.animationMixingDuration);
        int[] pixels = layer.skeleton.advance(clip, (layer.animationPaused ? 0 : layer.skeleton.scaledMillis(millis, layer.gdObject.timeScale)));
        if (pixels.Length != 0) {
            if (layer.worldImage.Length == 0) {
                Image first = Image.createRGBImage(pixels, layer.gdObject.width, layer.gdObject.height, true);
                layer.worldImage = new GDWorldImage[] { new GDWorldImage(first) };
            }
            layer.worldImage[0].setFrame(pixels);
        }
    }

    public virtual void setMixDuration(float seconds)
    {
    }

    // throws Exception
    public virtual int[] advance(string clip, long millis)
    {
        return new int[0];
    }

}

