// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Screen-space speech bubble with a multiline label and optional name tag. 
class GDChatBubble : JObjectBase
{
    int background_GDChatBubble;
    int tag_GDChatBubble;
    string message_GDChatBubble;
    string title_GDChatBubble;
    string[]@ lines_GDChatBubble;
    int x_GDChatBubble;
    int y_GDChatBubble;
    int width_GDChatBubble;
    int height_GDChatBubble;
    GDRichText@ style_GDChatBubble;
    GDRichText@ nameStyle_GDChatBubble;
    GDGameLayer@[]@ nameLayers_GDChatBubble;
    int[]@ pixels_GDChatBubble;
    int[]@ heading_GDChatBubble;

    // Java field initializers run after the super constructor
    void jfields_GDChatBubble()
    {
    
    
    this.message_GDChatBubble = "";
    this.title_GDChatBubble = "";
    @this.lines_GDChatBubble = array<string>(0);
    
    
    
    
    @this.style_GDChatBubble = GDRichText().jinit_GDRichText();
    @this.nameStyle_GDChatBubble = GDRichText().jinit_GDRichText();
    @this.nameLayers_GDChatBubble = array<GDGameLayer@>(0);
    @this.pixels_GDChatBubble = array<int>(0);
    @this.heading_GDChatBubble = array<int>(0);
    }
    

    GDChatBubble@ jinit_GDChatBubble(string background, string tag)
    {
        this.jfields_GDChatBubble();
        this.background_GDChatBubble = GDRichText::rgb(background);
        this.tag_GDChatBubble = (tag.isEmpty() ? this.background_GDChatBubble : GDRichText::rgb(tag));
        return this;
    }
    

    void update(int x, int y, string message, string title)
    {
        this.x_GDChatBubble = x;
        this.y_GDChatBubble = y;
        this.title_GDChatBubble = title;
        if (!(this.message_GDChatBubble == message)) {
            this.message_GDChatBubble = message;
            @this.lines_GDChatBubble = String::split(message, "\n", -1);
        }
    }
    

    void nameLayer(GDGameLayer@ layer)
    {
        if (int(this.nameLayers_GDChatBubble.length()) == 0 || this.nameLayers_GDChatBubble[0] !is layer) {
            @this.nameLayers_GDChatBubble = array<GDGameLayer@> = {layer};
        }
    }
    

    void paint(Graphics@ graphics, GDGameLayer@ layer)
    {
        this.style_GDChatBubble.size = (int(this.lines_GDChatBubble.length()) > 4 ? 16 : 20);
        this.style_GDChatBubble.color = 0;
        int w = Math::max(100, layer.gdObject.width_GDChatBubble + 48);
        int h = Math::max(60, layer.gdObject.height_GDChatBubble + 36);
        int px = this.x_GDChatBubble - 32;
        int py = this.y_GDChatBubble - 24 - h;
        if (w != this.width_GDChatBubble || h != this.height_GDChatBubble) {
            this.width_GDChatBubble = w;
            this.height_GDChatBubble = h;
            @this.pixels_GDChatBubble = array<int>(w * (h + 24));
            for (int row = 0; row < h + 24; row++) {
                int radius = Math::max(0, 10 - Math::min(row, h - 1 - row));
                int inset = (row < h ? 10 - int(jdoubleToInt(Math::sqrt(100 - radius * radius))) : 0);
                int start = (row < h ? inset : 32);
                int end = (row < h ? w - inset : 32 + h + 24 - row);
                for (int col = start; col < end; col++) {
                    this.pixels_GDChatBubble[row * w + col] = int(0xff000000) | this.background_GDChatBubble;
                }
            }
        }
        graphics.drawRGB(this.pixels_GDChatBubble, 0, w, px, py, w, h + 24, true);
        if (!this.title_GDChatBubble.isEmpty()) {
            int labelWidth = 15 + int(this.title_GDChatBubble.length()) * 10;
            if (int(this.heading_GDChatBubble.length()) != labelWidth * 24) {
                @this.heading_GDChatBubble = array<int>(labelWidth * 24);
                for (int i = 0; i < int(this.heading_GDChatBubble.length()); i++) {
                    this.heading_GDChatBubble[i] = int(0xff000000) | this.tag_GDChatBubble;
                }
            }
            graphics.drawRGB(this.heading_GDChatBubble, 0, labelWidth, px - 3, py - 15, labelWidth, 24, true);
            if (int(this.nameLayers_GDChatBubble.length()) != 0) {
                this.nameStyle_GDChatBubble.size = 15;
                this.nameStyle_GDChatBubble.color = int(0xffffff);
                this.nameStyle_GDChatBubble.paint(graphics, this.nameLayers_GDChatBubble[0], px + 4, py - 12);
            }
        }
        if (!this.style_GDChatBubble.paint(graphics, layer, px + 24, py + 18)) {
            this.fallback(graphics);
        }
    }
    

    void fallback(Graphics@ graphics)
    {
        Font@ font = graphics.getFont();
        int row = font.getHeight();
        int longest = font.stringWidth(this.title_GDChatBubble);
        { auto@ jeach0 = this.lines_GDChatBubble; for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
            string line = jeach0[jindex0];
            longest = Math::max(longest, font.stringWidth(line));
        } }
        int left = this.x_GDChatBubble - 32;
        int top = this.y_GDChatBubble - 24 - this.height_GDChatBubble;
        int previous = graphics.getColor();
        graphics.setColor(this.background_GDChatBubble);
        graphics.fillRoundRect(left, top, longest + 48, row * int(this.lines_GDChatBubble.length()) + 36, 20, 20);
        for (int index = 0; index < 25; index++) {
            graphics.drawLine(this.x_GDChatBubble, this.y_GDChatBubble - index, this.x_GDChatBubble + index, this.y_GDChatBubble - index);
        }
        graphics.setColor(0);
        for (int index = 0; index < int(this.lines_GDChatBubble.length()); index++) {
            graphics.drawString(this.lines_GDChatBubble[index], left + 24, top + 18 + index * row, Graphics::LEFT | Graphics::TOP);
        }
        if (!this.title_GDChatBubble.isEmpty()) {
            graphics.setColor(this.tag_GDChatBubble);
            graphics.fillRoundRect(left - 3, top - row / 2, font.stringWidth(this.title_GDChatBubble) + 16, row + 6, 10, 10);
            graphics.setColor(int(0xffffff));
            graphics.drawString(this.title_GDChatBubble, left + 4, top - row / 2 + 3, Graphics::LEFT | Graphics::TOP);
        }
        graphics.setColor(previous);
    }
}

namespace GDChatBubble
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NONE = GDChatBubble().jinit_GDChatBubble("255;255;255", "");
    }

    GDChatBubble@ jcell_NONE;
    GDChatBubble@ get_NONE() property { jclinit(); return jcell_NONE; }
    void set_NONE(GDChatBubble@ value) property { jclinit(); @jcell_NONE = value; }
}

