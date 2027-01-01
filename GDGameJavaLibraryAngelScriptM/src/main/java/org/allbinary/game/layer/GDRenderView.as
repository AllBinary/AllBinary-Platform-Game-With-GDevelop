// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
class GDRenderView : JObjectBase
{
    AllBinaryGameLayerManager@ layers_GDRenderView;
    int left;
    int top;
    int width_GDRenderView;
    int height_GDRenderView;
    string excluded_GDRenderView;
    string projectPart_GDRenderView;

    // Java field initializers run after the super constructor
    void jfields_GDRenderView()
    {
    @this.layers_GDRenderView = AllBinaryGameLayerManager::getNullInstance();
    
    
    
    
    this.excluded_GDRenderView = "";
    this.projectPart_GDRenderView = "";
    }

    GDRenderView@ jinit_GDRenderView()
    {
        this.jfields_GDRenderView();
        return this;
    }
    

    void showProject(string part, int width, int height)
    {
        this.width_GDRenderView = width;
        this.height_GDRenderView = height;
        this.projectPart_GDRenderView = part;
    }
    

    void capture(AllBinaryGameLayerManager@ layers, int left, int top, int width, int height, string excluded)
    {
        @this.layers_GDRenderView = layers;
        this.left = left;
        this.top = top;
        this.width_GDRenderView = width;
        this.height_GDRenderView = height;
        this.excluded_GDRenderView = excluded;
    }
    

    bool paint(Graphics@ graphics, int x, int y, int width, int height)
    {
        if (int(this.projectPart_GDRenderView.length()) > 0) {
            int color = graphics.getColor();
            GDProjectEditor::getInstance().paintPart(graphics, this.projectPart_GDRenderView, x, y, this.width_GDRenderView, this.height_GDRenderView);
            graphics.setColor(color);
            return true;
        }
        if (this.width_GDRenderView <= 0 || this.height_GDRenderView <= 0 || width <= 0 || height <= 0) {
            return false;
        }
        int clipX = graphics.getClipX();
        int clipY = graphics.getClipY();
        int clipW = graphics.getClipWidth();
        int clipH = graphics.getClipHeight();
        if (x >= clipX + clipW || y >= clipY + clipH || x + width <= clipX || y + height <= clipY) {
            return true;
        }
        GDCameraProjection@ projection = GDCameraProjection::getInstance();
        int saved = projection.clipViewport(graphics, x, y, width, height);
        bool mapped = false;
        {
            Throwable@ jfinally0; bool jfdone0 = false;
            try {
            mapped = projection.viewport(graphics, x, y, (float(this.width_GDRenderView) == 0 ? jdiv(float(this.width_GDRenderView), float(width)) : float(width) / float(this.width_GDRenderView)), (float(this.height_GDRenderView) == 0 ? jdiv(float(this.height_GDRenderView), float(height)) : float(height) / float(this.height_GDRenderView)));
            if (!mapped) {
                { jfdone0 = true; {
            if (mapped) {
                projection.transform(graphics, 1.0);
            }
            projection.restoreViewport(graphics, saved, clipX, clipY, clipW, clipH);
        } return false; }
            }
            for (int i = this.layers_GDRenderView.getSize() - 1; i >= 0; i--) {
                if (!((cast<GDGameLayer>(this.layers_GDRenderView.getLayerAt(i)) !is null))) {
                    continue;
                }
                GDGameLayer@ item = cast<GDGameLayer>(this.layers_GDRenderView.getLayerAt(i));
                if (!item.isVisible() || item.isDestroyed() || item.renderView !is GDRenderView::EMPTY || (this.excluded_GDRenderView == item.gdObject.name)) {
                    continue;
                }
                item.paintView(graphics, this.left, this.top, true);
            }
            } catch {
                @jfinally0 = jcatch();
            } if (!jfdone0) {
            if (mapped) {
                projection.transform(graphics, 1.0);
            }
            projection.restoreViewport(graphics, saved, clipX, clipY, clipW, clipH); }
            if (jfinally0 !is null) { jthrow(jfinally0); }
        }
        return true;
    }
}

namespace GDRenderView
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDRenderView().jinit_GDRenderView();
    }

    GDRenderView@ jcell_EMPTY;
    GDRenderView@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDRenderView@ value) property { jclinit(); @jcell_EMPTY = value; }
}

