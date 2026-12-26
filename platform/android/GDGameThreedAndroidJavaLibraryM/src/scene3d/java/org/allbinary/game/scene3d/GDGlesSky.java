package org.allbinary.game.scene3d;

import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;

/** Feather mismatched skybox edges in cube coordinates. Each side uses the same weights at a shared edge. */
final class GDGlesSky {
    // Front, right, back, left, top, bottom. Signed axis numbers follow the drawing transforms.
    private static final int[] NORMAL={2,1,-2,-1,3,-3};
    private static final int[] RIGHT={1,-2,-1,2,1,1};
    private static final int[] DOWN={-3,-3,-3,-3,2,-2};
    private final int[][] faces=new int[6][];
    private final int side;

    GDGlesSky(final AssetManager assets,final ArrayList<String> names) throws IOException {
        if (names.size()!=6) { throw new IOException("Six sky textures required"); }
        int size=0;
        for (int i=0;i<names.size();i++) {
            try (final InputStream input=assets.open(GDGlesScene.ROOT+names.get(i))) {
                final Bitmap original=BitmapFactory.decodeStream(input);
                if (original==null) { throw new IOException("Invalid sky texture "+names.get(i)); }
                if (i==0) { size=Math.max(2,Math.min(1024,Integer.highestOneBit(original.getWidth()))); }
                final Bitmap face=Bitmap.createScaledBitmap(original,size,size,true);
                this.faces[i]=new int[size*size];
                face.getPixels(this.faces[i],0,size,0,0,size,size);
                if (face!=original) { face.recycle(); }
                original.recycle();
            }
        }
        this.side=size;
    }

    private static void set(final float[] position,final int axis,final float value) {
        position[Math.abs(axis)-1]=axis<0 ? -value : value;
    }

    private static float get(final float[] position,final int axis) {
        final float value=position[Math.abs(axis)-1];
        return axis<0 ? -value : value;
    }

    private int pixel(final float value) {
        return Math.max(0,Math.min(this.side-1,Math.round((this.side-1)*(value+1)/2)));
    }

    private int blend(final float[] position) {
        float red=0;
        float green=0;
        float blue=0;
        float total=0;
        for (int i=0;i<6;i++) {
            final float distance=GDGlesSky.get(position,GDGlesSky.NORMAL[i]);
            if (distance<=0.6f) { continue; }
            final float t=(distance-0.6f)*2.5f;
            final float weight=t*t*(3-2*t);
            final int x=this.pixel(GDGlesSky.get(position,GDGlesSky.RIGHT[i]));
            final int y=this.pixel(GDGlesSky.get(position,GDGlesSky.DOWN[i]));
            final int rgb=this.faces[i][y*this.side+x];
            red+=weight*((rgb>>>16)&255);
            green+=weight*((rgb>>>8)&255);
            blue+=weight*(rgb&255);
            total+=weight;
        }
        return 0xff000000 | Math.round(red/total)<<16 | Math.round(green/total)<<8 | Math.round(blue/total);
    }

    Bitmap texture(final int face) {
        final int[] pixels=this.faces[face].clone();
        final float[] direction=new float[3];
        GDGlesSky.set(direction,GDGlesSky.NORMAL[face],1);
        for (int y=0;y<this.side;y++) {
            final float v=2f*y/(this.side-1)-1;
            GDGlesSky.set(direction,GDGlesSky.DOWN[face],v);
            for (int x=0;x<this.side;x++) {
                final float u=2f*x/(this.side-1)-1;
                if (Math.abs(u)<=0.6f && Math.abs(v)<=0.6f) { continue; }
                GDGlesSky.set(direction,GDGlesSky.RIGHT[face],u);
                pixels[y*this.side+x]=this.blend(direction);
            }
        }
        return Bitmap.createBitmap(pixels,this.side,this.side,Bitmap.Config.ARGB_8888);
    }
}
