/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import java.util.HashMap;
import javax.microedition.lcdui.Image;

/** A single optional animation binding per live layer. */
@groovy.transform.CompileStatic
public class GDSkeletalSprite {
    public static final GDSkeletalSprite EMPTY = new GDSkeletalSprite();

    private static final HashMap<String, Factory> FACTORIES = new HashMap<>();

    private double fractionalMillis;

    protected float horizontalAnchor;

    protected float verticalAnchor;

    public final int offsetX(final int width) {
        return Math.round(((float) (width * this.horizontalAnchor)));
    }

    public final int offsetY(final int height) {
        return Math.round(((float) (height * this.verticalAnchor)));
    }

    @groovy.transform.PackageScope final long scaledMillis(final long elapsed, final float speed) {
        if (elapsed <= 0 || speed == 0) {
            return 0;
        }
        final double scaled = this.fractionalMillis + elapsed * Math.abs(((double) speed));
        final long whole = ((long) scaled);
        this.@fractionalMillis = scaled - whole;
        return whole;
    }

    public static class Factory {
        public GDSkeletalSprite create(final int width, final int height) throws Exception {
            return GDSkeletalSprite.EMPTY;
        }

    }

    protected static final class Texture {
        public final int width;

        public final int height;

        public final int[] pixels;

        public Texture(final String asset) throws Exception {
            final Image source = GDWorldImage.load(asset);
            this.@width = source.getWidth();
            this.@height = source.getHeight();
            this.@pixels = new int[this.width * this.height];
            source.getRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height);
        }

    }

    public static void register(final String key, final Factory factory) {
        GDSkeletalSprite.FACTORIES.put(key, factory);
    }

    public static void update(final GDGameLayer layer, final String key, final long millis) throws Exception {
        if (layer.@skeleton === GDSkeletalSprite.EMPTY) {
            final Factory factory = GDSkeletalSprite.FACTORIES.get(key);
            if (factory == null) {
                throw new IllegalStateException('Missing skeletal sprite factory ' + key);
            }
            final int width = layer.@gdObject.@width;
            final int height = layer.@gdObject.@height;
            if (width <= 0 || height <= 0) {
                return;
            }
            layer.@skeleton = factory.create(width, height);
        }
        final String clip = layer.@gdObject.getAnimationFromIndex(layer.@gdObject.@animation);
        layer.@skeleton.setMixDuration(layer.@gdObject.@animationMixingDuration);
        final int[] pixels = layer.@skeleton.advance(clip, layer.@animationPaused ? 0 : layer.@skeleton.scaledMillis(millis, layer.@gdObject.@timeScale));
        if (pixels.length != 0) {
            if (layer.@worldImage.length == 0) {
                final Image first = Image.createRGBImage(pixels, layer.@gdObject.@width, layer.@gdObject.@height, true);
                layer.@worldImage = new GDWorldImage[] {new GDWorldImage(first)};
            }
            layer.@worldImage[0].setFrame(pixels);
        }
    }

    protected void setMixDuration(final float seconds) {
    }

    protected int[] advance(final String clip, final long millis) throws Exception {
        return new int[0];
    }

}


