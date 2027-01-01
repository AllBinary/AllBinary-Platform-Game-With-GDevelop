// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Text properties used by BBText and label-effect events. 
class GDRichText : JObjectBase
{
    bool markup;
    string family;
    string align;
    int size;
    double fontScale;
    double fontPixels;
    double naturalWrap;
    int wrap;
    int color;
    int outline;
    int outlineWidth;
    bool shadow;
    int shadowColor;
    int distance;
    double direction;
    int drawnLines;
    int drawnStyles;

    // Java field initializers run after the super constructor
    void jfields_GDRichText()
    {
    
    this.family = "Arial";
    this.align = "left";
    this.size = 24;
    this.fontScale = 1.0;
    this.fontPixels = 24.0;
    
    
    this.color = int(0xffffff);
    
    
    
    
    
    
    
    
    }

    GDRichText@ jinit_GDRichText()
    {
        this.jfields_GDRichText();
        return this;
    }
    

    void refreshDimensions()
    {
        this.size = Math::max(1, int(Math::round(this.fontPixels * this.fontScale)));
        this.wrap = Math::max(0, int(Math::round(this.naturalWrap * this.fontScale)));
    }
    

    void configure(string font, string alignment, int fontSize, int color, int width)
    {
        this.markup = true;
        this.family = font;
        this.align = alignment;
        this.size = fontSize;
        this.fontPixels = double(fontSize);
        this.naturalWrap = double(width);
        this.color = color;
        this.wrap = width;
    }
    

    void configureOutlined(string alignment, int fontSize, int color, int width, string strokeColor, int strokeWidth)
    {
        this.configure(this.family, alignment, fontSize, color, width);
        this.markup = false;
        this.outline = GDRichText::rgb(strokeColor);
        this.outlineWidth = strokeWidth;
    }
    

    bool paint(Graphics@ graphics, GDGameLayer@ layer, int x, int y)
    {
        return GDRichText::renderer.paint(this, graphics, layer, x, y);
    }
}

namespace GDRichText
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NONE = GDRichText().jinit_GDRichText();
        @jcell_renderer = GDRichText_Renderer().jinit_GDRichText_Renderer();
    }

    GDRichText@ jcell_NONE;
    GDRichText@ get_NONE() property { jclinit(); return jcell_NONE; }
    void set_NONE(GDRichText@ value) property { jclinit(); @jcell_NONE = value; }

    GDRichText_Renderer@ jcell_renderer;
    GDRichText_Renderer@ get_renderer() property { jclinit(); return jcell_renderer; }
    void set_renderer(GDRichText_Renderer@ value) property { jclinit(); @jcell_renderer = value; }
    

    void install(GDRichText_Renderer@ renderer)
    {
        @GDRichText::renderer = renderer;
    }
    

    int rgb(string value)
    {
        if (String::startsWith(value, "#")) {
            return Integer::parseInt(String::substring(value, 1), 16);
        }
        int first = String::indexOf(value, uint16(';'));
        int last = String::lastIndexOf(value, uint16(';'));
        if (first <= 0 || first == last) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException(value));
        }
        auto jo1 = (Integer::parseInt(String::substring(value, 0, first)) << 16); auto jo2 = jo1 | (Integer::parseInt(String::substring(value, first + 1, last)) << 8); return jo2 | Integer::parseInt(String::substring(value, last + 1));
    }
}

class GDRichText_Renderer : JObjectBase
{

    GDRichText_Renderer@ jinit_GDRichText_Renderer()
    {
        return this;
    }
        

        bool paint(GDRichText@ style, Graphics@ graphics, GDGameLayer@ layer, int x, int y)
        {
            return false;
        }
}

