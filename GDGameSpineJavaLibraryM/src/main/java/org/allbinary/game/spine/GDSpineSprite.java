package org.allbinary.game.spine;

import org.allbinary.game.layer.GDSkeletalSprite;

/** One skeleton and one reusable raster surface per live GD layer. */
public final class GDSpineSprite extends GDSkeletalSprite {
    public static final class Factory extends GDSkeletalSprite.Factory {
        private final String skeleton;
        private final String atlas;
        private final String[] pages;
        private final String[] textures;
        private final byte[] binary;
        private final String[] loops;
        private final boolean useSkeletonOrigin;
        private Texture[] cached=new Texture[0];

        public static Factory singleTexture(final String[] skeleton, final String[] atlas, final String texture,
                final String[] loops) {
            return Factory.singleTextureWithOrigin(skeleton, atlas, texture, loops, false);
        }

        public static Factory singleTextureWithOrigin(final String[] skeleton, final String[] atlas, final String texture,
                final String[] loops, final boolean useSkeletonOrigin) {
            return new Factory(skeleton, atlas, new String[]{Factory.firstPage(atlas)}, new String[]{texture},
                    loops, useSkeletonOrigin, false);
        }

        private static String firstPage(final String[] atlas) {
            final String text = Factory.join(atlas).trim();
            final int end = text.indexOf('\n');
            return end < 0 ? text : text.substring(0, end).trim();
        }

        public Factory(final String[] skeleton, final String[] atlas, final String[] pages, final String[] textures,
                final String[] loops, final boolean useSkeletonOrigin, final boolean binary) {
            if (pages.length == 0 || pages.length != textures.length) {
                throw new IllegalArgumentException("Expected a texture for each atlas page");
            }
            this.useSkeletonOrigin = useSkeletonOrigin;
            this.skeleton = binary ? "" : Factory.join(skeleton);
            this.binary = binary ? Factory.unpack(skeleton) : new byte[0];
            this.atlas=Factory.join(atlas);
            this.pages = pages;
            this.textures = textures;
            this.loops=loops;
        }

        static byte[] unpack(final String[] chunks) {
            int count = 0;
            for (final String chunk : chunks) { count += chunk.length(); }
            if (count <= 0 || count > 32 * 1024 * 1024) { throw new IllegalArgumentException("Invalid Spine binary length"); }
            final byte[] result = new byte[count];
            int index = 0;
            for (final String chunk : chunks) {
                for (int i = 0; i < chunk.length(); i++) {
                    final char value = chunk.charAt(i);
                    if (value > 255) { throw new IllegalArgumentException("Invalid Spine binary byte"); }
                    result[index++] = (byte) value;
                }
            }
            return result;
        }

        private static String join(final String[] chunks) {
            final StringBuilder result=new StringBuilder();
            for (final String chunk : chunks) { result.append(chunk); }
            return result.toString();
        }

        @Override public GDSpineSprite create(final int width, final int height) throws Exception {
            final GDSpineAnimation animation = this.binary.length == 0
                    ? GDSpineAnimation.readJson(this.skeleton,this.atlas)
                    : GDSpineAnimation.readBinary(this.binary,this.atlas);
            if (this.cached.length==0) {
                final Texture[] loaded = new Texture[this.textures.length];
                for (int i = 0; i < loaded.length; i++) { loaded[i] = new Texture(this.textures[i]); }
                this.cached = loaded;
            }
            return new GDSpineSprite(animation,this.pages,this.cached,this.loops,width,height,this.useSkeletonOrigin);
        }
    }

    private final GDSpineAnimation animation;
    private final GDSpineRasterizer rasterizer;
    private final String[] loops;
    private final int[] unchanged=new int[0];
    private String clip="";
    private long elapsed;

    private GDSpineSprite(final GDSpineAnimation animation, final String[] pages, final Texture[] textures, final String[] loops,
            final int width, final int height, final boolean useSkeletonOrigin) {
        this.animation=animation;
        this.loops=loops;
        this.rasterizer=new GDSpineRasterizer(width,height,animation.getBoundsX(),animation.getBoundsY(),
                animation.getBoundsWidth(),animation.getBoundsHeight());
        for (int i = 0; i < pages.length; i++) {
            final Texture texture = textures[i];
            this.rasterizer.page(pages[i], texture.width, texture.height, texture.pixels);
        }
        if (useSkeletonOrigin) {
            this.horizontalAnchor = this.rasterizer.horizontalAnchor();
            this.verticalAnchor = this.rasterizer.verticalAnchor();
        }
    }

    private boolean repeats(final String name) {
        for (final String item : this.loops) {
            if (item.equals(name)) { return true; }
        }
        return false;
    }

    public GDSpineAnimation getAnimation() { return this.animation; }

    @Override protected void setMixDuration(final float seconds) {
        this.animation.setDefaultMix(seconds);
    }

    @Override protected int[] advance(final String name, final long millis) {
        if (!this.clip.equals(name)) {
            if (!this.animation.setAnimationLooping(name,this.repeats(name))) {
                throw new IllegalArgumentException("Unknown Spine animation "+name);
            }
            this.clip=name;
            this.elapsed=0;
        } else {
            if (!this.animation.isPlaying() || millis<=0) { return this.unchanged; }
            this.elapsed+=millis;
            if (this.elapsed<16) { return this.unchanged; }
            this.animation.advanceMillis(this.elapsed);
            this.elapsed=0;
        }
        return this.rasterizer.render(this.animation);
    }
}
