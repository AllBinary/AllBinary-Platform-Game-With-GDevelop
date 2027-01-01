// Generated Code Do Not Modify

using System;
using System.Linq;
using Font = javax.microedition.lcdui.Font;
using Graphics = javax.microedition.lcdui.Graphics;

namespace org.allbinary.game.layer;

// Screen-space speech bubble with a multiline label and optional name tag. 
public class GDChatBubble
{
    public static readonly GDChatBubble NONE = new GDChatBubble("255;255;255", "");
    private readonly int background;
    private readonly int tag;
    private string message = "";
    private string title = "";
    private string[] lines = new string[0];
    private int x = 0;
    private int y = 0;
    private int width = 0;
    private int height = 0;
    public GDChatBubble(string background, string tag)
    {
        this.background = GDRichText.rgb(background);
        this.tag = ((tag.Length == 0) ? this.background : GDRichText.rgb(tag));
    }

    public virtual void update(int x, int y, string message, string title)
    {
        this.x = x;
        this.y = y;
        this.title = title;
        if (!this.message.Equals(message)) {
            this.message = message;
            this.lines = message.split("\n", -1);
        }
    }

    private readonly GDRichText style = new GDRichText();
    private readonly GDRichText nameStyle = new GDRichText();
    private GDGameLayer[] nameLayers = new GDGameLayer[0];
    public virtual void nameLayer(GDGameLayer layer)
    {
        if (this.nameLayers.Length == 0 || this.nameLayers[0] != layer) {
            this.nameLayers = new GDGameLayer[] { layer };
        }
    }

    private int[] pixels = new int[0];
    private int[] heading = new int[0];
    public virtual void paint(Graphics graphics, GDGameLayer layer)
    {
        this.style.size = (this.lines.Length > 4 ? 16 : 20);
        this.style.color = 0;
        int w = Math.Max(100, layer.gdObject.width + 48);
        int h = Math.Max(60, layer.gdObject.height + 36);
        int px = this.x - 32;
        int py = this.y - 24 - h;
        if (w != this.width || h != this.height) {
            this.width = w;
            this.height = h;
            this.pixels = new int[w * (h + 24)];
            for (int row = 0; row < h + 24; row++) {
                int radius = Math.Max(0, 10 - Math.Min(row, h - 1 - row));
                int inset = (row < h ? 10 - ((int) Math.Sqrt(100 - radius * radius)) : 0);
                int start = (row < h ? inset : 32);
                int end = (row < h ? w - inset : 32 + h + 24 - row);
                for (int col = start; col < end; col++) {
                    this.pixels[row * w + col] = unchecked((int) 0xff000000) | this.background;
                }
            }
        }
        graphics.drawRGB(this.pixels, 0, w, px, py, w, h + 24, true);
        if (!(this.title.Length == 0)) {
            int labelWidth = 15 + this.title.Length * 10;
            if (this.heading.Length != labelWidth * 24) {
                this.heading = new int[labelWidth * 24];
                for (int i = 0; i < this.heading.Length; i++) {
                    this.heading[i] = unchecked((int) 0xff000000) | this.tag;
                }
            }
            graphics.drawRGB(this.heading, 0, labelWidth, px - 3, py - 15, labelWidth, 24, true);
            if (this.nameLayers.Length != 0) {
                this.nameStyle.size = 15;
                this.nameStyle.color = 0xffffff;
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
        foreach (string line in this.lines) {
            longest = Math.Max(longest, font.stringWidth(line));
        }
        int left = this.x - 32;
        int top = this.y - 24 - this.height;
        int previous = graphics.getColor();
        graphics.setColor(this.background);
        graphics.fillRoundRect(left, top, longest + 48, row * this.lines.Length + 36, 20, 20);
        for (int index_swtLocal0 = 0; index_swtLocal0 < 25; index_swtLocal0++) {
            graphics.drawLine(this.x, this.y - index_swtLocal0, this.x + index_swtLocal0, this.y - index_swtLocal0);
        }
        graphics.setColor(0);
        for (int index_swtLocal1 = 0; index_swtLocal1 < this.lines.Length; index_swtLocal1++) {
            graphics.drawString(this.lines[index_swtLocal1], left + 24, top + 18 + index_swtLocal1 * row, Graphics.LEFT | Graphics.TOP);
        }
        if (!(this.title.Length == 0)) {
            graphics.setColor(this.tag);
            graphics.fillRoundRect(left - 3, top - row / 2, font.stringWidth(this.title) + 16, row + 6, 10, 10);
            graphics.setColor(0xffffff);
            graphics.drawString(this.title, left + 4, top - row / 2 + 3, Graphics.LEFT | Graphics.TOP);
        }
        graphics.setColor(previous);
    }

}

