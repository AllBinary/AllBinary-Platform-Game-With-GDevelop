// Generated Code Do Not Modify

using System;
using System.Linq;
using Graphics = javax.microedition.lcdui.Graphics;
using GDProjectEditor = org.allbinary.game.canvas.GDProjectEditor;

namespace org.allbinary.game.layer;

// Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
public class GDRenderView
{
    public static readonly GDRenderView EMPTY = new GDRenderView();
    private AllBinaryGameLayerManager layers = AllBinaryGameLayerManager.getNullInstance();
    public int left = 0;
    public int top = 0;
    private int width = 0;
    private int height = 0;
    private string excluded = "";
    private string projectPart = "";
    public virtual void showProject(string part, int width, int height)
    {
        this.width = width;
        this.height = height;
        this.projectPart = part;
    }

    public virtual void capture(AllBinaryGameLayerManager layers, int left, int top, int width, int height, string excluded)
    {
        this.layers = layers;
        this.left = left;
        this.top = top;
        this.width = width;
        this.height = height;
        this.excluded = excluded;
    }

    // throws Exception
    public virtual bool paint(Graphics graphics, int x, int y, int width, int height)
    {
        if (this.projectPart.Length > 0) {
            int color = graphics.getColor();
            GDProjectEditor.getInstance().paintPart(graphics, this.projectPart, x, y, this.width, this.height);
            graphics.setColor(color);
            return true;
        }
        if (this.width <= 0 || this.height <= 0 || width <= 0 || height <= 0) {
            return false;
        }
        int clipX = graphics.getClipX();
        int clipY = graphics.getClipY();
        int clipW = graphics.getClipWidth();
        int clipH = graphics.getClipHeight();
        if (x >= clipX + clipW || y >= clipY + clipH || x + width <= clipX || y + height <= clipY) {
            return true;
        }
        GDCameraProjection projection = GDCameraProjection.getInstance();
        int saved = projection.clipViewport(graphics, x, y, width, height);
        bool mapped = false;
        try {
            mapped = projection.viewport(graphics, x, y, ((float) width) / ((float) this.width), ((float) height) / ((float) this.height));
            if (!mapped) {
                return false;
            }
            for (int i = this.layers.getSize() - 1; i >= 0; i--) {
                if (!(this.layers.getLayerAt(i) is GDGameLayer)) {
                    continue;
                }
                GDGameLayer item = ((GDGameLayer) this.layers.getLayerAt(i));
                if (!item.isVisible() || item.isDestroyed() || item.renderView != GDRenderView.EMPTY || this.excluded.Equals(item.gdObject.name)) {
                    continue;
                }
                item.paintView(graphics, this.left, this.top, true);
            }
        } finally {
            if (mapped) {
                projection.transform(graphics, 1.0);
            }
            projection.restoreViewport(graphics, saved, clipX, clipY, clipW, clipH);
        }
        return true;
    }

}

