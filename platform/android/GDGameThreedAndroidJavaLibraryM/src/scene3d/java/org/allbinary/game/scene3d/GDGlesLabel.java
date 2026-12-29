package org.allbinary.game.scene3d;

import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.Typeface;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.HashMap;
import javax.microedition.khronos.opengles.GL10;
import org.allbinary.game.scene3d.GDGlesScene.GlesActor;

/** Render generated labels into transparent GL textures and compose panel skins at layout size. */
final class GDGlesLabel {
    final String name;
    private String atlas="";
    private String descriptor="";
    private int fontScale=1;
    double x;
    double y;
    final String font;
    double size;
    String color;
    String value;
    String layer="";
    boolean visible=true;
    double scale=1;
    float opacity=1;

    double measure() { return GDGlesLabel.paint(this.color,this.size).measureText(this.value); }
    private final double limit;
    boolean centered;
    private boolean dirty=true;
    private final GlesActor surface;

    GDGlesLabel(final String name,final double x,final double y,final String font,final double size,
            final String color,final String text) {
        this(name,x,y,font,size,color,text,0,false);
    }

    GDGlesLabel(final String name,final double x,final double y,final String font,final double size,
            final String color,final String text,final double width,final boolean centered) {
        this.name=name;
        this.x=x;
        this.y=y;
        this.font=font;
        this.size=size;
        this.color=color;
        this.value=text;
        this.limit=width;
        this.centered=centered;
        this.surface=new GlesActor(name,"#text:"+name,new String[0],false,false,false,x,y,0,1,1,0,0,0);
    }

    GDGlesLabel(final String name,final double x,final double y,final String descriptor,final String atlas,
            final int scale,final String color,final String value) {
        this(name,x,y,"",scale,color,value);
        this.descriptor=descriptor;
        this.atlas=atlas;
        this.fontScale=scale;
    }

    void setFontSize(final double size) {
        if (size>0 && this.size!=size) { this.size=size; this.dirty=true; }
    }
    void setColor(final String color) {
        if (!this.color.equals(color)) { this.color=color; this.dirty=true; }
    }
    void update(final String value) {
        if (!value.equals(this.value)) {
            this.value=value;
            this.dirty=true;
        }
    }

    private static Paint paint(final String color,final double size) {
        final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG|Paint.FILTER_BITMAP_FLAG);
        final float[] rgb=GDGlesScene.color(color);
        paint.setColor(Color.rgb(Math.round(255*rgb[0]),Math.round(255*rgb[1]),Math.round(255*rgb[2])));
        paint.setTextSize((float)size);
        return paint;
    }

    Bitmap render(final AssetManager assets) {
        if (!this.descriptor.isEmpty()) {
            try (final InputStream stream=assets.open(GDGlesScene.ROOT+this.atlas)) {
                final GDSceneGlyphs font=new GDSceneGlyphs(new String(GDGlesTerrain.read(assets,this.descriptor),"UTF-8"));
                final Bitmap glyphs=BitmapFactory.decodeStream(stream);
                if (glyphs==null) { throw new IOException("Invalid bitmap font "+this.atlas); }
                final Bitmap output=Bitmap.createBitmap(Math.max(1,font.measure(this.value,this.fontScale)),
                        Math.max(1,font.lineHeight*this.fontScale),Bitmap.Config.ARGB_8888);
                final Canvas canvas=new Canvas(output);
                final Paint tint=GDGlesLabel.paint(this.color,this.size);
                tint.setColorFilter(new PorterDuffColorFilter(tint.getColor(),PorterDuff.Mode.SRC_IN));
                int x=0;
                for (int i=0;i<this.value.length();i++) {
                    final int ch=this.value.charAt(i);
                    if (!font.glyphs.containsKey(ch)) { continue; }
                    final HashMap<String,Integer> glyph=font.glyphs.get(ch);
                    final int left=glyph.get("x");
                    final int top=glyph.get("y");
                    final int width=glyph.get("width");
                    final int height=glyph.get("height");
                    final int dx=x+this.fontScale*glyph.get("xoffset");
                    final int dy=this.fontScale*glyph.get("yoffset");
                    canvas.drawBitmap(glyphs,new Rect(left,top,left+width,top+height),
                            new Rect(dx,dy,dx+width*this.fontScale,dy+height*this.fontScale),tint);
                    x+=this.fontScale*glyph.get("xadvance");
                }
                glyphs.recycle();
                return output;
            } catch (final IOException failure) {
                throw new IllegalStateException("Cannot load bitmap label "+this.name,failure);
            }
        }
        final Paint paint=GDGlesLabel.paint(this.color,this.size);
        if (!this.font.isEmpty()) {
            try {
                paint.setTypeface(Typeface.createFromAsset(assets,GDGlesScene.ROOT+this.font));
            } catch (final RuntimeException unsupported) {
                paint.setTypeface(Typeface.DEFAULT);
            }
        }
        final ArrayList<String> lines=new ArrayList<>();
        int width=(int)Math.ceil(this.limit);
        for (final String part:this.value.split("\n",-1)) {
            String rest=part;
            while (this.limit>0 && paint.measureText(rest)>this.limit) {
                final int end=Math.max(1,paint.breakText(rest,true,(float)this.limit,new float[1]));
                final int split=rest.lastIndexOf(' ',end);
                final int length=split>0 ? split : end;
                lines.add(rest.substring(0,length));
                rest=rest.substring(length).trim();
            }
            lines.add(rest);
            width=Math.max(width,(int)Math.ceil(paint.measureText(rest)));
        }
        final int lineHeight=(int)Math.ceil(paint.getFontSpacing());
        final Bitmap image=Bitmap.createBitmap(Math.max(1,width+2),Math.max(1,lines.size()*lineHeight),Bitmap.Config.ARGB_8888);
        final Canvas canvas=new Canvas(image);
        if (this.centered) { paint.setTextAlign(Paint.Align.CENTER); }
        for (int i=0;i<lines.size();i++) {
            final float x=this.centered ? width/2f : 1;
            final float baseline=lineHeight*i-paint.ascent();
            final int fill=paint.getColor();
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(Math.max(2,paint.getTextSize()*0.1f));
            paint.setColor(Color.rgb(24,38,48));
            canvas.drawText(lines.get(i),x,baseline,paint);
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(fill);
            canvas.drawText(lines.get(i),x,baseline,paint);
        }
        return image;
    }

    void draw(final GL10 gl,final GDGlesScene scene) {
        if (!this.visible || this.value.isEmpty()) { return; }
        if (this.dirty || !scene.meshes.containsKey(this.surface.textureKey)) {
            final Bitmap image=this.render(scene.assets);
            this.surface.width=image.getWidth();
            this.surface.height=image.getHeight();
            try {
                final GDGlesMesh texture=new GDGlesMesh(gl,image,this.surface);
                if (scene.meshes.containsKey(this.surface.textureKey)) { scene.meshes.get(this.surface.textureKey).release(gl); }
                scene.meshes.put(this.surface.textureKey,texture);
            } catch (final IOException failure) {
                throw new IllegalStateException(this.name,failure);
            }
            this.dirty=false;
        }
        final GDGlesMesh mesh=scene.meshes.get(this.surface.textureKey);
        this.surface.width=mesh.imageWidth*this.scale;
        this.surface.height=mesh.imageHeight*this.scale;
        double y=this.y;
        if (scene.labels.get(this.name)==this && y>=scene.height/2.0 && y<scene.height) {
            y=Math.min(y,Math.max(0,scene.safeBottom()-this.surface.height-2));
        }
        this.surface.move(this.centered ? this.x-this.surface.width/2 : this.x,y);
        this.surface.overlay=true;
        this.surface.opacity=this.opacity;
        mesh.draw(gl,this.surface);
    }

    static Bitmap panel(final AssetManager assets,final String file,final GlesActor target,final int[] edge,
            final String text,final double size,final String color,final double offset) throws IOException {
        final int w=(int)target.width;
        final int h=(int)target.height;
        final Bitmap output=Bitmap.createBitmap(w,h,Bitmap.Config.ARGB_8888);
        final Canvas canvas=new Canvas(output);
        final Paint paint=GDGlesLabel.paint(color,size);
        try (final InputStream stream=assets.open(GDGlesScene.ROOT+file)) {
            final Bitmap skin=BitmapFactory.decodeStream(stream);
            if (skin==null) { throw new IOException("Bad button "+file); }
            final int sw=skin.getWidth();
            final int sh=skin.getHeight();
            final int left=Math.min(edge[0],Math.min(sw,w)/2);
            final int top=Math.min(edge[1],Math.min(sh,h)/2);
            final int right=Math.min(edge[2],Math.min(sw,w)/2);
            final int bottom=Math.min(edge[3],Math.min(sh,h)/2);
            final int[] sx={0,left,sw-right,sw};
            final int[] sy={0,top,sh-bottom,sh};
            final int[] dx={0,left,w-right,w};
            final int[] dy={0,top,h-bottom,h};
            for (int i=0;i<3;i++) {
                for (int j=0;j<3;j++) {
                    canvas.drawBitmap(skin,new Rect(sx[i],sy[j],sx[i+1],sy[j+1]),new Rect(dx[i],dy[j],dx[i+1],dy[j+1]),paint);
                }
            }
            skin.recycle();
        }
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setTextSize((float)(size*Math.min(1,(w-10)/Math.max(1,paint.measureText(text)))));
        canvas.drawText(text,w/2f,(h-paint.ascent()-paint.descent())/2+(float)offset,paint);
        return output;
    }
}
