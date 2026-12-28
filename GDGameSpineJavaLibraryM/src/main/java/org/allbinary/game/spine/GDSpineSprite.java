package org.allbinary.game.spine;

import org.allbinary.game.layer.GDSkeletalSprite;

/** One skeleton and one reusable raster surface per live GD layer. */
public final class GDSpineSprite extends GDSkeletalSprite {
    public static final class Factory extends GDSkeletalSprite.Factory {
        private final String skeleton;
        private final String atlas;
        private final String texture;
        private final String[] loops;
        private final boolean useSkeletonOrigin;
        private Texture[] cached=new Texture[0];

        public Factory(final String[] skeleton, final String[] atlas, final String texture, final String[] loops) {
            this(skeleton, atlas, texture, loops, false);
        }

        public Factory(final String[] skeleton, final String[] atlas, final String texture, final String[] loops,
                final boolean useSkeletonOrigin) {
            this.useSkeletonOrigin = useSkeletonOrigin;
            this.skeleton=Factory.join(skeleton);
            this.atlas=Factory.join(atlas);
            this.texture=texture;
            this.loops=loops;
        }

        private static String join(final String[] chunks) {
            final StringBuilder result=new StringBuilder();
            for (final String chunk : chunks) { result.append(chunk); }
            return result.toString();
        }

        @Override public GDSpineSprite create(final int width, final int height) throws Exception {
            if (this.cached.length==0) { this.cached=new Texture[]{new Texture(this.texture)}; }
            return new GDSpineSprite(GDSpineAnimation.readJson(this.skeleton,this.atlas),this.cached[0],this.loops,width,height,this.useSkeletonOrigin);
        }
    }

    private final GDSpineAnimation animation;
    private final GDSpineRasterizer rasterizer;
    private final Texture texture;
    private final String[] loops;
    private final int[] unchanged=new int[0];
    private String page="";
    private String clip="";
    private long elapsed;

    private GDSpineSprite(final GDSpineAnimation animation, final Texture texture, final String[] loops,
            final int width, final int height, final boolean useSkeletonOrigin) {
        this.animation=animation;
        this.texture=texture;
        this.loops=loops;
        this.rasterizer=new GDSpineRasterizer(width,height,animation.getBoundsX(),animation.getBoundsY(),
                animation.getBoundsWidth(),animation.getBoundsHeight());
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
            if (!this.animation.setAnimation(name,this.repeats(name))) {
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
        for (int i=0;i<this.animation.getDrawCount();i++) {
            final String textureName=this.animation.getDraw(i).getTexture();
            if (this.page.isEmpty()) {
                this.page=textureName;
                this.rasterizer.page(textureName,this.texture.width,this.texture.height,this.texture.pixels);
            } else if (!this.page.equals(textureName)) {
                throw new IllegalArgumentException("Missing Spine page "+textureName);
            }
        }
        return this.rasterizer.render(this.animation);
    }
}
