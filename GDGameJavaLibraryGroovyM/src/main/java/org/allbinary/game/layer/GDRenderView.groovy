/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;
import org.allbinary.game.canvas.GDProjectEditor;

/** Render a camera snapshot into the bounds of an existing sprite at its own draw order. */
@groovy.transform.CompileStatic
public final class GDRenderView {
    public static final GDRenderView EMPTY = new GDRenderView();

    private AllBinaryGameLayerManager layers = AllBinaryGameLayerManager.getNullInstance();

    public int left;

    public int top;

    private int width;

    private int height;

    private String excluded = '';

    private String projectPart = '';

    /** Shows a part of the project editor in this size instead of a camera snapshot. */
    public void showProject(final String part, final int width, final int height) {
        this.@width = width;
        this.@height = height;
        this.@projectPart = part;
    }

    public void capture(final AllBinaryGameLayerManager layers, final int left, final int top, final int width, final int height, final String excluded) {
        this.@layers = layers;
        this.@left = left;
        this.@top = top;
        this.@width = width;
        this.@height = height;
        this.@excluded = excluded;
    }

    public boolean paint(final Graphics graphics, final int x, final int y, final int width, final int height) throws Exception {
        if (this.projectPart.length() > 0) {
            final int color = graphics.getColor();
            GDProjectEditor.getInstance().paintPart(graphics, this.projectPart, x, y, this.width, this.height);
            graphics.setColor(color);
            return true;
        }
        if (this.width <= 0 || this.height <= 0 || width <= 0 || height <= 0) {
            return false;
        }
        final int clipX = graphics.getClipX();
        final int clipY = graphics.getClipY();
        final int clipW = graphics.getClipWidth();
        final int clipH = graphics.getClipHeight();
        if (x >= clipX + clipW || y >= clipY + clipH || x + width <= clipX || y + height <= clipY) {
            return true;
        }
        final GDCameraProjection projection = GDCameraProjection.getInstance();
        final int saved = projection.clipViewport(graphics, x, y, width, height);
        boolean mapped = false;
        try {
            mapped = projection.viewport(graphics, x, y, ((float) (((float) width) / this.width)), ((float) (((float) height) / this.height)));
            if (!mapped) {
                return false;
            }
            for (int i = this.layers.getSize() - 1; i >= 0; i--) {
                if (!(this.layers.getLayerAt(i) instanceof GDGameLayer)) {
                    continue;
                }
                final GDGameLayer item = ((GDGameLayer) this.layers.getLayerAt(i));
                if (!item.isVisible() || item.isDestroyed() || item.@renderView !== GDRenderView.EMPTY || this.excluded.equals(item.@gdObject.@name)) {
                    continue;
                }
                item.paintView(graphics, this.left, this.top, true);
            }
        } finally {
            if (mapped) {
                projection.transform(graphics, 1.0d);
            }
            projection.restoreViewport(graphics, saved, clipX, clipY, clipW, clipH);
        }
        return true;
    }

}


