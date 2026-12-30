package org.allbinary.game.spine;

import com.esotericsoftware.spine.Animation;
import java.awt.image.BufferedImage;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Arrays;
import javax.imageio.ImageIO;
import junit.framework.TestCase;

public final class GDSpineRasterizerTest extends TestCase {
    public void testSkeletonOrigin() {
        final GDSpineRasterizer centred = new GDSpineRasterizer(100, 100, -20, -20, 40, 40);
        TestCase.assertEquals(0.5f, centred.horizontalAnchor(), 0.0001f);
        TestCase.assertEquals(0.5f, centred.verticalAnchor(), 0.0001f);
        final GDSpineRasterizer offset = new GDSpineRasterizer(200, 100, -10, -10, 40, 40);
        TestCase.assertEquals(0.375f, offset.horizontalAnchor(), 0.0001f);
        TestCase.assertEquals(0.75f, offset.verticalAnchor(), 0.0001f);
    }

    public void testSharedEdgeAndTextureCoordinates() {
        final GDSpineRasterizer surface=new GDSpineRasterizer(2,2,0,0,2,2);
        final int[] colors={0x80ff0000,0xff00ff00,0xff0000ff,0x80ffffff};
        surface.page("tex",2,2,colors);
        final int[] result=surface.draw("tex",new float[]{0,2,2,2,2,0,0,0},new float[]{0,0,1,0,1,1,0,1},
                new int[]{0,1,2,0,3,2},-1,0,"normal",false);
        assertTrue(Arrays.equals(colors,result));
    }

    public void testAllBinaryByteValuesRoundTrip() {
        final byte[] source = new byte[256];
        for (int i = 0; i < source.length; i++) { source[i] = (byte) i; }
        final String data = new String(source, StandardCharsets.ISO_8859_1);
        final byte[] decoded = GDSpineSprite.Factory.unpack(new String[]{data.substring(0, 127), data.substring(127)});
        TestCase.assertTrue(Arrays.equals(source, decoded));
    }

    public void testBinaryMultiPageRaster() throws Exception {
        final String root = System.getProperty("gd.spine.upstream", "");
        if (root.isEmpty()) { return; }
        final Path folder = Paths.get(root, "dragon");
        final byte[] data = Files.readAllBytes(folder.resolve("dragon-ess.skel"));
        final String packed = new String(data, StandardCharsets.ISO_8859_1);
        final String atlas = new String(Files.readAllBytes(folder.resolve("dragon-pma.atlas")), StandardCharsets.UTF_8);
        final GDSpineAnimation player = GDSpineAnimation.readBinary(GDSpineSprite.Factory.unpack(new String[]{packed}), atlas);
        final Animation clip = (Animation) player.getSkeleton().getData().getAnimations().get(0);
        player.setAnimationLooping(clip.getName(), true);
        final GDSpineRasterizer surface = new GDSpineRasterizer(256, 256, player.getBoundsX(), player.getBoundsY(),
                player.getBoundsWidth(), player.getBoundsHeight());
        for (int i = 1; i <= 6; i++) {
            final String name = "dragon-pma" + (i == 1 ? "" : "_" + i) + ".png";
            final BufferedImage image = ImageIO.read(folder.resolve(name).toFile());
            final int width = image.getWidth();
            final int height = image.getHeight();
            surface.page(name, width, height, image.getRGB(0, 0, width, height, new int[width * height], 0, width));
        }
        final int[] first = surface.render(player).clone();
        player.advanceMillis(400);
        final int[] second = surface.render(player);
        int changes = 0;
        for (int i = 0; i < first.length; i++) {
            if (first[i] != second[i]) { changes++; }
        }
        TestCase.assertTrue("Changed pixels " + changes, changes > 100);
    }

    public void testTintAndAlpha() {
        assertEquals(0x80ff0000,GDSpineRasterizer.blend(0x80800000,0,-1,0,0,true));
        assertEquals(0xff123456,GDSpineRasterizer.blend(0xff000000,0,-1,0x123456,0,false));
        assertEquals(0xff80007f,GDSpineRasterizer.blend(0x80ff0000,0xff0000ff,-1,0,0,false));
        assertEquals(0xffff00ff,GDSpineRasterizer.blend(0xffff0000,0xff0000ff,-1,0,1,false));
        assertEquals(0xff000000,GDSpineRasterizer.blend(0xffff0000,0xff0000ff,-1,0,2,false));
        assertEquals(0xffff00ff,GDSpineRasterizer.blend(0xffff0000,0xff0000ff,-1,0,3,false));
    }

    public void testConcaveClipAndInverse() {
        final GDSpineRasterizer surface=new GDSpineRasterizer(4,4,0,0,4,4);
        final float[] mask={0,4,4,4,4,3,1,3,1,0,0,0};
        final float[] corners={0,4,4,4,4,0,0,0};
        final int[] triangles={0,1,2,2,3,0};
        surface.page("pixel",1,1,new int[]{-1});
        for (final boolean inverse : new boolean[]{false,true}) {
            surface.clip(mask,inverse);
            final int color=inverse ? 0xff112233 : 0xff445566;
            final int[] pixels=surface.draw("pixel",corners,new float[8],triangles,color,0,"normal",false);
            for (int i=0;i<16;i++) {
                assertEquals(i<4 || i%4==0 ? 0xff445566 : inverse ? 0xff112233 : 0,pixels[i]);
            }
        }
    }

    public void testExportFrames() throws Exception {
        final String root=System.getProperty("gd.spine.examples","");
        if (root.isEmpty()) { return; }
        this.render(Paths.get(root,"calcopus-spine-demo","assets"),"Octopus","idle");
        this.render(Paths.get(root,"music jukebox","Spine"),"PSX Disk","Disk Front");
    }

    private void render(final Path folder, final String name, final String clip) throws Exception {
        final GDSpineAnimation player;
        try (final InputStream json=Files.newInputStream(folder.resolve(name+".json"));
                final InputStream atlas=Files.newInputStream(folder.resolve(name+".atlas"))) {
            player=GDSpineAnimation.readJsonStreams(json,atlas);
        }
        assertTrue(player.setAnimation(clip));
        final GDSpineRasterizer surface=new GDSpineRasterizer(384,384,player.getBoundsX(),player.getBoundsY(),
                player.getBoundsWidth(),player.getBoundsHeight());
        final BufferedImage image=ImageIO.read(folder.resolve(name+".png").toFile());
        final int width=image.getWidth();
        final int height=image.getHeight();
        final int[] pixels=new int[width*height];
        image.getRGB(0,0,width,height,pixels,0,width);
        surface.page(name+".png",width,height,pixels);
        final int[] before=surface.render(player).clone();
        player.update(player.getDuration()*0.37f);
        final int[] after=surface.render(player);
        int visible=0;
        int changed=0;
        for (int i=0;i<before.length;i++) {
            if ((before[i]>>>24)>32) { visible++; }
            if (before[i]!=after[i]) { changed++; }
        }
        System.out.println(name+" visible="+visible+" changed="+changed);
        assertTrue(visible>2000);
        assertTrue(changed>100);
    }
}
