// Generated Code Do Not Modify
module org_allbinary_game_layer_GDRenderView;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_canvas_GDProjectEditor;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_GDCameraProjection;
static import org_allbinary_game_layer_GDGameLayer;

//Render a camera snapshot into the bounds of an existing sprite at its own draw order.
final class GDRenderView : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDProjectEditor = org_allbinary_game_canvas_GDProjectEditor.GDProjectEditor;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias GDCameraProjection = org_allbinary_game_layer_GDCameraProjection.GDCameraProjection;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    private AllBinaryGameLayerManager layers; alias layers_jfield = layers;
    int left; alias left_jfield = left;
    int top; alias top_jfield = top;
    private int width; alias width_jfield = width;
    private int height; alias height_jfield = height;
    private string excluded = ""; alias excluded_jfield = excluded;
    private string projectPart = ""; alias projectPart_jfield = projectPart;
    private static __gshared GDRenderView jcell_EMPTY;
    static ref GDRenderView EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDRenderView();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDRenderView()
{
    this.layers = AllBinaryGameLayerManager.getNullInstance();
}

this()
{
    this.jfields_GDRenderView();
}
    

    void showProject(string part, int width, int height)
    {
        this.width_jfield = width;
        this.height_jfield = height;
        this.projectPart = part;
    }
    

    void capture(AllBinaryGameLayerManager layers, int left, int top, int width, int height, string excluded)
    {
        this.layers = layers;
        this.left_jfield = left;
        this.top_jfield = top;
        this.width_jfield = width;
        this.height_jfield = height;
        this.excluded = excluded;
    }
    

    bool paint(Graphics graphics, int x, int y, int width, int height)
    {
        if (jlength(this.projectPart) > 0) {
            int color = graphics.getColor();
            GDProjectEditor.getInstance().paintPart(graphics, this.projectPart, x, y, this.width_jfield, this.height_jfield);
            graphics.setColor(color);
            return true;
        }
        if (this.width_jfield <= 0 || this.height_jfield <= 0 || width <= 0 || height <= 0) {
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
        { bool jthrown0; void jfinally0() {
            if (mapped) {
                projection.transform(graphics, 1.0);
            }
            projection.restoreViewport(graphics, saved, clipX, clipY, clipW, clipH);
        }
        try {
            mapped = projection.viewport(graphics, x, y, cast(float) (width) / cast(float) (this.width_jfield), cast(float) (height) / cast(float) (this.height_jfield));
            if (!mapped) {
                return false;
            }
            for (int i = this.layers.getSize() - 1; i >= 0; i--) {
                if (!((jcast!(GDGameLayer)(this.layers.getLayerAt(i)) !is null))) {
                    continue;
                }
                GDGameLayer item = jcast!(GDGameLayer)(this.layers.getLayerAt(i));
                if (!item.isVisible() || item.isDestroyed() || item.renderView !is GDRenderView.EMPTY || jstring_equals(this.excluded, item.gdObject.name)) {
                    continue;
                }
                item.paintView(graphics, this.left_jfield, this.top_jfield, true);
            }
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
        return true;
    }
}

