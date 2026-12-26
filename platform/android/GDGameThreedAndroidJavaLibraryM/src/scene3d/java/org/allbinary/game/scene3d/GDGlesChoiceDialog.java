package org.allbinary.game.scene3d;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import java.io.IOException;
import javax.microedition.khronos.opengles.GL10;
import org.allbinary.game.scene3d.GDGlesScene.GlesActor;

/** Texture adapter for the authored two-choice panel and bitmap font. */
final class GDGlesChoiceDialog extends GDSceneEventState.Dialog {
    private final Paint paint=new Paint(Paint.FILTER_BITMAP_FLAG);
    private final GlesActor surface;
    private final int margin;
    private final String border;
    private final GDGlesLabel message;
    private final GDGlesLabel positive;
    private final GDGlesLabel negative;

    GDGlesChoiceDialog(final String name,final String layer,final int x,final int y,final int width,final int height,
            final String background,final int margin,final String buttonArt,final String descriptor,final String font,
            final String message,final int scale,final String yes,final String no,final int[] positive,final int[] negative) {
        super(name,layer,x,y,width,height,positive,negative);
        this.surface=new GlesActor(name,background,new String[0],false,false,false,x,y,0,width,height,0,0,0);
        this.surface.overlay=true;
        this.surface.textureKey="#dialog:"+name;
        this.margin=margin;
        this.border=buttonArt;
        this.message=new GDGlesLabel(name,0,0,descriptor,font,scale,"255;255;255",message);
        this.positive=new GDGlesLabel(name,0,0,descriptor,font,1,"255;255;255",yes);
        this.negative=new GDGlesLabel(name,0,0,descriptor,font,1,"255;255;255",no);
    }

    private void button(final GDGlesScene scene,final Canvas panel,final int[] bounds,final GDGlesLabel label) throws IOException {
        final GlesActor button=new GlesActor(this.name,this.border,new String[0],false,false,false,
                bounds[0],bounds[1],0,bounds[2],bounds[3],0,0,0);
        final Bitmap skin=GDGlesLabel.panel(scene.assets,this.border,button,new int[]{10,10,10,10},"",1,"255;255;255",0);
        panel.drawBitmap(skin,bounds[0],bounds[1],this.paint);
        skin.recycle();
        final Bitmap text=label.render(scene.assets);
        panel.drawBitmap(text,bounds[0]+(bounds[2]-text.getWidth())/2f,bounds[1]+(bounds[3]-text.getHeight())/2f,this.paint);
        text.recycle();
    }

    void prepare(final GL10 gl,final GDGlesScene scene) throws IOException {
        final int[] edges={this.margin,this.margin,this.margin,this.margin};
        final Bitmap panel=GDGlesLabel.panel(scene.assets,this.surface.asset,this.surface,edges,"",1,"255;255;255",0);
        final Canvas canvas=new Canvas(panel);
        final Bitmap message=this.message.render(scene.assets);
        canvas.drawBitmap(message,this.margin+2,this.margin,this.paint);
        message.recycle();
        this.button(scene,canvas,this.yes,this.positive);
        this.button(scene,canvas,this.no,this.negative);
        scene.meshes.put(this.surface.textureKey,new GDGlesMesh(gl,panel,this.surface));
    }

    void draw(final GL10 gl,final GDGlesScene scene) {
        scene.meshes.get(this.surface.textureKey).draw(gl,this.surface);
    }
}
