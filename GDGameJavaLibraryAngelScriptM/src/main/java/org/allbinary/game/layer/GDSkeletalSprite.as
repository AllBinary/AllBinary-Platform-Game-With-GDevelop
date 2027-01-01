// Generated Code Do Not Modify
// package org.allbinary.game.layer

// A single optional animation binding per live layer. 
class GDSkeletalSprite : JObjectBase
{
    double fractionalMillis_GDSkeletalSprite;
    float horizontalAnchor;
    float verticalAnchor;

    GDSkeletalSprite@ jinit_GDSkeletalSprite()
    {
        return this;
    }
    

    int offsetX(int width)
    {
        return Math::round(float(width) * this.horizontalAnchor);
    }
    

    int offsetY(int height)
    {
        return Math::round(float(height) * this.verticalAnchor);
    }
    

    int64 scaledMillis(int64 elapsed, float speed)
    {
        if (elapsed <= 0 || speed == 0.0f) {
            return 0;
        }
        double scaled = this.fractionalMillis_GDSkeletalSprite + elapsed * Math::abs(double(speed));
        int64 whole = jdoubleToLong(scaled);
        this.fractionalMillis_GDSkeletalSprite = scaled - double(whole);
        return whole;
    }
    

    void setMixDuration(float seconds)
    {
    }
    

    int[]@ advance(string clip, int64 millis)
    {
        return array<int>(0);
    }
}

namespace GDSkeletalSprite
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDSkeletalSprite().jinit_GDSkeletalSprite();
        @jcell_FACTORIES = HashMap().jinit_HashMap();
    }

    GDSkeletalSprite@ jcell_EMPTY;
    GDSkeletalSprite@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDSkeletalSprite@ value) property { jclinit(); @jcell_EMPTY = value; }

    HashMap@ jcell_FACTORIES;
    HashMap@ get_FACTORIES() property { jclinit(); return jcell_FACTORIES; }
    void set_FACTORIES(HashMap@ value) property { jclinit(); @jcell_FACTORIES = value; }
    

    void register(string key, GDSkeletalSprite_Factory@ factory)
    {
        GDSkeletalSprite::FACTORIES.put(jbox(key), factory);
    }
    

    void update(GDGameLayer@ layer, string key, int64 millis)
    {
        if (layer.skeleton is GDSkeletalSprite::EMPTY) {
            GDSkeletalSprite_Factory@ factory = cast<GDSkeletalSprite_Factory>(GDSkeletalSprite::FACTORIES.get(jbox(key)));
            if (factory is null) {
                jthrow(IllegalStateException().jinit_IllegalStateException("Missing skeletal sprite factory " + key));
            }
            int width = layer.gdObject.width;
            int height = layer.gdObject.height;
            if (width <= 0 || height <= 0) {
                return;
            }
            @layer.skeleton = factory.create(width, height);
        }
        string clip = layer.gdObject.getAnimationFromIndex(layer.gdObject.animation);
        layer.skeleton.setMixDuration(layer.gdObject.animationMixingDuration);
        int[]@ pixels = layer.skeleton.advance(clip, (layer.animationPaused ? 0 : layer.skeleton.scaledMillis(millis, layer.gdObject.timeScale)));
        if (int(pixels.length()) != 0) {
            if (int(layer.worldImage.length()) == 0) {
                Image@ first = Image::createRGBImage(pixels, layer.gdObject.width, layer.gdObject.height, true);
                @layer.worldImage = array<GDWorldImage@> = {GDWorldImage().jinit_GDWorldImage(first)};
            }
            layer.worldImage[0].setFrame(pixels);
        }
    }
}

class GDSkeletalSprite_Factory : JObjectBase
{

    GDSkeletalSprite_Factory@ jinit_GDSkeletalSprite_Factory()
    {
        return this;
    }
        

        GDSkeletalSprite@ create(int width, int height)
        {
            return GDSkeletalSprite::EMPTY;
        }
}

class GDSkeletalSprite_Texture : JObjectBase
{
    int width;
    int height;
    int[]@ pixels;
        

        GDSkeletalSprite_Texture@ jinit_GDSkeletalSprite_Texture(string asset)
        {
            Image@ source = GDWorldImage::load(asset);
            this.width = source.getWidth();
            this.height = source.getHeight();
            @this.pixels = array<int>(this.width * this.height);
            source.getRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height);
            return this;
        }
}

