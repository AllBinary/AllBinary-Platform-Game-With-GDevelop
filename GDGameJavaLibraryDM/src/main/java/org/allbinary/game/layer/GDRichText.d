// Generated Code Do Not Modify
module org_allbinary_game_layer_GDRichText;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDGameLayer;

//Text properties used by BBText and label-effect events.
final class GDRichText : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    bool markup; alias markup_jfield = markup;
    string family = "Arial"; alias family_jfield = family;
    string align_ = "left"; alias align__jfield = align_;
    int size = 24; alias size_jfield = size;
    double fontScale = 1.0; alias fontScale_jfield = fontScale;
    double fontPixels = 24.0; alias fontPixels_jfield = fontPixels;
    double naturalWrap = 0; alias naturalWrap_jfield = naturalWrap;
    int wrap; alias wrap_jfield = wrap;
    int color = 0xffffff; alias color_jfield = color;
    int outline; alias outline_jfield = outline;
    int outlineWidth; alias outlineWidth_jfield = outlineWidth;
    bool shadow; alias shadow_jfield = shadow;
    int shadowColor; alias shadowColor_jfield = shadowColor;
    int distance; alias distance_jfield = distance;
    double direction = 0; alias direction_jfield = direction;
    int drawnLines; alias drawnLines_jfield = drawnLines;
    int drawnStyles; alias drawnStyles_jfield = drawnStyles;
    private static __gshared GDRichText jcell_NONE;
    static ref GDRichText NONE() { jclinit(); return jcell_NONE; }
    private static __gshared GDRichText.Renderer jcell_renderer;
    private static ref GDRichText.Renderer renderer() { jclinit(); return jcell_renderer; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NONE = new GDRichText();
    jcell_renderer = new GDRichText.Renderer();
}
    

    static void install(GDRichText.Renderer renderer)
    {
        GDRichText.renderer = renderer;
    }
    

    void refreshDimensions()
    {
        this.size = Math.max(1, jprim!(int)(Math.round(this.fontPixels * this.fontScale)));
        this.wrap = Math.max(0, jprim!(int)(Math.round(this.naturalWrap * this.fontScale)));
    }
    

    void configure(string font, string alignment, int fontSize, int color, int width)
    {
        this.markup = true;
        this.family = font;
        this.align_ = alignment;
        this.size = fontSize;
        this.fontPixels = cast(double) (fontSize);
        this.naturalWrap = cast(double) (width);
        this.color_jfield = color;
        this.wrap = width;
    }
    

    void configureOutlined(string alignment, int fontSize, int color, int width, string strokeColor, int strokeWidth)
    {
        this.configure(this.family, alignment, fontSize, color, width);
        this.markup = false;
        this.outline = GDRichText.rgb(strokeColor);
        this.outlineWidth = strokeWidth;
    }
    

    static int rgb(string value)
    {
        if (jstring_startsWith(value, "#")) {
            return Integer.parseInt(jstring_substring(value, 1), 16);
        }
        int first = jstring_indexOf(value, cast(wchar) ';');
        int last = jstring_lastIndexOf(value, cast(wchar) ';');
        if (first <= 0 || first == last) {
            throw jthrowable(new JIllegalArgumentException(value));
        }
        return (Integer.parseInt(jstring_substring(value, 0, first)) << 16) | (Integer.parseInt(jstring_substring(value, first + 1, last)) << 8) | Integer.parseInt(jstring_substring(value, last + 1));
    }
    

    bool paint(Graphics graphics, GDGameLayer layer, int x, int y)
    {
        return GDRichText.renderer.paint(this, graphics, layer, x, y);
    }

    static class Renderer : JObjectBase
    {
        

        bool paint(GDRichText style, Graphics graphics, GDGameLayer layer, int x, int y)
        {
            return false;
        }
    }
}

