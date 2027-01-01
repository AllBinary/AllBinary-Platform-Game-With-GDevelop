// Generated Code Do Not Modify
module org_allbinary_game_layer_GDChatBubble;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDRichText;
static import org_allbinary_game_layer_GDGameLayer;

//Screen-space speech bubble with a multiline label and optional name tag.
final class GDChatBubble : JObjectBase
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDRichText = org_allbinary_game_layer_GDRichText.GDRichText;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    private int background; alias background_jfield = background;
    private int tag; alias tag_jfield = tag;
    private string message = ""; alias message_jfield = message;
    private string title = ""; alias title_jfield = title;
    private string[] lines; alias lines_jfield = lines;
    private int x; alias x_jfield = x;
    private int y; alias y_jfield = y;
    private int width; alias width_jfield = width;
    private int height; alias height_jfield = height;
    private GDRichText style; alias style_jfield = style;
    private GDRichText nameStyle; alias nameStyle_jfield = nameStyle;
    private GDGameLayer[] nameLayers; alias nameLayers_jfield = nameLayers;
    private int[] pixels; alias pixels_jfield = pixels;
    private int[] heading; alias heading_jfield = heading;
    private static __gshared GDChatBubble jcell_NONE;
    static ref GDChatBubble NONE() { jclinit(); return jcell_NONE; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NONE = new GDChatBubble("255;255;255", "");
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDChatBubble()
{
    this.lines = jnewArray!(string[])(0);
    this.style = new GDRichText();
    this.nameStyle = new GDRichText();
    this.nameLayers = jnewArray!(GDGameLayer[])(0);
    this.pixels = jnewArray!(int[])(0);
    this.heading = jnewArray!(int[])(0);
}
    

    this(string background, string tag)
    {
        this.jfields_GDChatBubble();
        this.background = GDRichText.rgb(background);
        this.tag = (jstring_isEmpty(tag) ? this.background : GDRichText.rgb(tag));
    }
    

    void update(int x, int y, string message, string title)
    {
        this.x = x;
        this.y = y;
        this.title = title;
        if (!jstring_equals(this.message, message)) {
            this.message = message;
            this.lines = jstring_split(message, "\n", -1);
        }
    }
    

    void nameLayer(GDGameLayer layer)
    {
        if (cast(int) this.nameLayers.length == 0 || this.nameLayers[0] !is layer) {
            this.nameLayers = jtyped(cast(GDGameLayer[])[layer]);
        }
    }
    

    void paint(Graphics graphics, GDGameLayer layer)
    {
        this.style.size = (cast(int) this.lines.length > 4 ? 16 : 20);
        this.style.color_jfield = 0;
        int w = Math.max(100, layer.gdObject.width_jfield + 48);
        int h = Math.max(60, layer.gdObject.height_jfield + 36);
        int px = this.x - 32;
        int py = this.y - 24 - h;
        if (w != this.width_jfield || h != this.height_jfield) {
            this.width_jfield = w;
            this.height_jfield = h;
            this.pixels = jnewArray!(int[])(w * (h + 24));
            for (int row = 0; row < h + 24; row++) {
                int radius = Math.max(0, 10 - Math.min(row, h - 1 - row));
                int inset = (row < h ? 10 - jdoubleToInt(Math.sqrt(100 - radius * radius)) : 0);
                int start = (row < h ? inset : 32);
                int end = (row < h ? w - inset : 32 + h + 24 - row);
                for (int col = start; col < end; col++) {
                    this.pixels[row * w + col] = cast(int) 0xff000000 | this.background;
                }
            }
        }
        graphics.drawRGB(this.pixels, 0, w, px, py, w, h + 24, true);
        if (!jstring_isEmpty(this.title)) {
            int labelWidth = 15 + jlength(this.title) * 10;
            if (cast(int) this.heading.length != labelWidth * 24) {
                this.heading = jnewArray!(int[])(labelWidth * 24);
                for (int i = 0; i < cast(int) this.heading.length; i++) {
                    this.heading[i] = cast(int) 0xff000000 | this.tag;
                }
            }
            graphics.drawRGB(this.heading, 0, labelWidth, px - 3, py - 15, labelWidth, 24, true);
            if (cast(int) this.nameLayers.length != 0) {
                this.nameStyle.size = 15;
                this.nameStyle.color_jfield = 0xffffff;
                this.nameStyle.paint(graphics, this.nameLayers[0], px + 4, py - 12);
            }
        }
        if (!this.style.paint(graphics, layer, px + 24, py + 18)) {
            this.fallback(graphics);
        }
    }
    

    private void fallback(Graphics graphics)
    {
        Font font = graphics.getFont();
        int row = font.getHeight();
        int longest = font.stringWidth(this.title);
        foreach (string line; this.lines) {
            longest = Math.max(longest, font.stringWidth(line));
        }
        int left = this.x - 32;
        int top = this.y - 24 - this.height_jfield;
        int previous = graphics.getColor();
        graphics.setColor(this.background);
        graphics.fillRoundRect(left, top, longest + 48, row * cast(int) this.lines.length + 36, 20, 20);
        for (int index = 0; index < 25; index++) {
            graphics.drawLine(this.x, this.y - index, this.x + index, this.y - index);
        }
        graphics.setColor(0);
        for (int index = 0; index < cast(int) this.lines.length; index++) {
            graphics.drawString(this.lines[index], left + 24, top + 18 + index * row, Graphics.LEFT | Graphics.TOP);
        }
        if (!jstring_isEmpty(this.title)) {
            graphics.setColor(this.tag);
            graphics.fillRoundRect(left - 3, top - row / 2, font.stringWidth(this.title) + 16, row + 6, 10, 10);
            graphics.setColor(0xffffff);
            graphics.drawString(this.title, left + 4, top - row / 2 + 3, Graphics.LEFT | Graphics.TOP);
        }
        graphics.setColor(previous);
    }
}

