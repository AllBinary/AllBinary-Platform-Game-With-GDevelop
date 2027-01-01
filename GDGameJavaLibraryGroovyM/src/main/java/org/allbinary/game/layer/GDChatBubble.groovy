/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;

/** Screen-space speech bubble with a multiline label and optional name tag. */
@groovy.transform.CompileStatic
public final class GDChatBubble {
    public static final GDChatBubble NONE = new GDChatBubble('255;255;255', '');

    private final int background;

    private final int tag;

    private String message = '';

    private String title = '';

    private String[] lines = new String[0];

    private int x;

    private int y;

    private int width;

    private int height;

    public GDChatBubble(final String background, final String tag) {
        this.@background = GDRichText.rgb(background);
        this.@tag = tag.isEmpty() ? this.background : GDRichText.rgb(tag);
    }

    public void update(final int x, final int y, final String message, final String title) {
        this.@x = x;
        this.@y = y;
        this.@title = title;
        if (!this.message.equals(message)) {
            this.@message = message;
            this.@lines = message.split('\n', -1);
        }
    }

    private final GDRichText style = new GDRichText();

    private final GDRichText nameStyle = new GDRichText();

    private GDGameLayer[] nameLayers = new GDGameLayer[0];

    public void nameLayer(final GDGameLayer layer) {
        if (this.nameLayers.length == 0 || this.nameLayers[0] !== layer) {
            this.@nameLayers = new GDGameLayer[] {layer};
        }
    }

    private int[] pixels = new int[0];

    private int[] heading = new int[0];

    @groovy.transform.PackageScope void paint(final Graphics graphics, final GDGameLayer layer) {
        this.style.@size = this.lines.length > 4 ? 16 : 20;
        this.style.@color = 0;
        final int w = Math.max(100, layer.@gdObject.@width + 48);
        final int h = Math.max(60, layer.@gdObject.@height + 36);
        final int px = this.x - 32;
        final int py = this.y - 24 - h;
        if (w != this.width || h != this.height) {
            this.@width = w;
            this.@height = h;
            this.@pixels = new int[w * (h + 24)];
            for (int row = 0; row < h + 24; row++) {
                final int radius = Math.max(0, 10 - Math.min(row, h - 1 - row));
                final int inset = row < h ? 10 - ((int) Math.sqrt(100 - radius * radius)) : 0;
                final int start = row < h ? inset : 32;
                final int end = row < h ? w - inset : 32 + h + 24 - row;
                for (int col = start; col < end; col++) {
                    this.pixels[row * w + col] = ((int) 0xff000000L) | this.background;
                }
            }
        }
        graphics.drawRGB(this.pixels, 0, w, px, py, w, h + 24, true);
        if (!this.title.isEmpty()) {
            final int labelWidth = 15 + this.title.length() * 10;
            if (this.heading.length != labelWidth * 24) {
                this.@heading = new int[labelWidth * 24];
                for (int i = 0; i < this.heading.length; i++) {
                    this.heading[i] = ((int) 0xff000000L) | this.tag;
                }
            }
            graphics.drawRGB(this.heading, 0, labelWidth, px - 3, py - 15, labelWidth, 24, true);
            if (this.nameLayers.length != 0) {
                this.nameStyle.@size = 15;
                this.nameStyle.@color = 0xffffff;
                this.nameStyle.paint(graphics, this.nameLayers[0], px + 4, py - 12);
            }
        }
        if (!this.style.paint(graphics, layer, px + 24, py + 18)) {
            this.fallback(graphics);
        }
    }

    private void fallback(final Graphics graphics) {
        final Font font = graphics.getFont();
        final int row = font.getHeight();
        int longest = font.stringWidth(this.title);
        for (final String line : this.lines) {
            longest = Math.max(longest, font.stringWidth(line));
        }
        final int left = this.x - 32;
        final int top = this.y - 24 - this.height;
        final int previous = graphics.getColor();
        graphics.setColor(this.background);
        graphics.fillRoundRect(left, top, longest + 48, row * this.lines.length + 36, 20, 20);
        for (int index = 0; index < 25; index++) {
            graphics.drawLine(this.x, this.y - index, this.x + index, this.y - index);
        }
        graphics.setColor(0);
        for (int index = 0; index < this.lines.length; index++) {
            graphics.drawString(this.lines[index], left + 24, top + 18 + index * row, Graphics.LEFT | Graphics.TOP);
        }
        if (!this.title.isEmpty()) {
            graphics.setColor(this.tag);
            graphics.fillRoundRect(left - 3, top - Math.divideExact(row, 2), font.stringWidth(this.title) + 16, row + 6, 10, 10);
            graphics.setColor(0xffffff);
            graphics.drawString(this.title, left + 4, top - Math.divideExact(row, 2) + 3, Graphics.LEFT | Graphics.TOP);
        }
        graphics.setColor(previous);
    }

}


