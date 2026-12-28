package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL2;
import java.awt.image.BufferedImage;
import java.util.HashMap;
import java.util.HashSet;
import org.allbinary.game.scene3d.GDJoglScene.Piece;

/** Desktop font measurement and JOGL drawing for the shared Scene3D widgets. */
final class GDSceneWidgets extends GDSceneWidgetState<Piece> {
    private final GDJoglScene desktop;
    private final HashMap<String,GDSceneLabel> labels=new HashMap<>();

    GDSceneWidgets(final GDJoglScene scene) {
        super(scene);
        this.desktop=scene;
    }

    @Override
    boolean dragging(final String name) {
        return this.dragging(name,this.desktop.pointerOnLayerX(),this.desktop.pointerOnLayerY(),
                this.desktop.pressed,this.desktop.justPressed);
    }

    @Override
    boolean visibleLayer(final String layer) { return this.desktop.visibleLayer(layer); }

    @Override
    void label(final String name,final String font,final double size,final String color) throws Exception {
        super.label(name,font,size,color);
        this.labels.put(name,new GDSceneLabel(name,0,0,font,size,color,""));
    }

    void collect(final HashSet<String> assets,final HashMap<String,BufferedImage> images) {
        this.collect(assets);
        for (final GDSceneLabel label : this.labels.values()) {
            assets.add(label.name);
            images.put(label.name,label.bitmap);
        }
    }

    @Override
    void text(final Piece widget,final String value) {
        final GDSceneLabel label=this.labels.get(widget.name);
        this.text(widget,value,label.textWidth(value),label.bitmap.getHeight());
    }

    void image(final GL2 gl,final String name,final double x,final double y,final double width,
            final double height,final BufferedImage image) {
        if (width<=0 || height<=0) { return; }
        gl.glPushMatrix();
        try {
            gl.glTranslated(x,y,0);
            gl.glScaled(width/image.getWidth(),height/image.getHeight(),1);
            this.desktop.overlay(gl,name,image.getWidth()/2.0,image.getHeight()/2.0);
        } finally {
            gl.glPopMatrix();
        }
    }

    void draw(final GL2 gl,final HashMap<String,Integer> textures,final HashMap<String,BufferedImage> images) {
        this.draw(new Painter() {
            @Override
            void image(final String name,final double x,final double y,final double width,final double height) {
                GDSceneWidgets.this.image(gl,name,x,y,width,height,images.get(name));
            }

            @Override
            void label(final String name,final String value,final double x,final double y) {
                final GDSceneLabel label=GDSceneWidgets.this.labels.get(name);
                label.update(value);
                GDSceneWidgets.this.desktop.refreshLabel(gl,name,label);
                GDSceneWidgets.this.desktop.overlay(gl,name,x+label.bitmap.getWidth()/2.0,y+label.bitmap.getHeight()/2.0);
            }
        });
    }
}
