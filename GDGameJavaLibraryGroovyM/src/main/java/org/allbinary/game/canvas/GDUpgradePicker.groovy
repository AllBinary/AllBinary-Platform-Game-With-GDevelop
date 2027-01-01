/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;

/** Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. */
@groovy.transform.CompileStatic
public final class GDUpgradePicker {
    public static final GDUpgradePicker EMPTY = new GDUpgradePicker('', '', '', 0, 0, false, false, false);

    private static final class Card {
        @groovy.transform.PackageScope final String id;

        @groovy.transform.PackageScope final String title;

        @groovy.transform.PackageScope final String description;

        @groovy.transform.PackageScope final String icon;

        @groovy.transform.PackageScope final String rarity;

        @groovy.transform.PackageScope final String badge;

        @groovy.transform.PackageScope final String stat;

        Card(final String id, final String title, final String description, final String icon, final String rarity, final String badge, final String stat) {
            this.@id = id;
            this.@title = title;
            this.@description = description;
            this.@icon = icon;
            this.@rarity = rarity;
            this.@badge = badge;
            this.@stat = stat;
        }

        @groovy.transform.PackageScope int color() {
            if ('Legendary'.equalsIgnoreCase(this.rarity)) {
                return 0xffbd42;
            }
            if ('Epic'.equalsIgnoreCase(this.rarity)) {
                return 0xc48aff;
            }
            if ('Rare'.equalsIgnoreCase(this.rarity)) {
                return 0x61c9ff;
            }
            return 0x7be3b2;
        }

    }

    private final ArrayList<Card> cards = new ArrayList<>();

    private final String originalTitle;

    private final String originalSubtitle;

    private final String originalRerollText;

    private final int originalCount;

    private final int spacing;

    private final boolean pause;

    private final boolean darken;

    private final boolean escape;

    private long lastFrame = -1;

    private long pickedFrame = -1;

    private long rerollFrame = -1;

    private String picked = '';

    private int focused;

    private int[] bounds = new int[0];

    private boolean opened;

    private double previousScale = 1;

    @groovy.transform.PackageScope String title;

    @groovy.transform.PackageScope String subtitle;

    @groovy.transform.PackageScope String rerollText;

    @groovy.transform.PackageScope int rerolls;

    public GDUpgradePicker(final String title, final String subtitle, final String rerollText, final int rerolls, final int spacing, final boolean pause, final boolean darken, final boolean escape) {
        this.@originalTitle = title;
        this.@originalSubtitle = subtitle;
        this.@originalRerollText = rerollText;
        this.@originalCount = Math.max(0, rerolls);
        this.@spacing = Math.max(0, spacing);
        this.@pause = pause;
        this.@darken = darken;
        this.@escape = escape;
        this.reset();
    }

    public void reset() {
        this.clear();
        this.@title = this.originalTitle;
        this.@subtitle = this.originalSubtitle;
        this.@rerollText = this.originalRerollText;
        this.@rerolls = this.originalCount;
        this.@opened = false;
        this.@lastFrame = -1;
        this.@pickedFrame = -1;
        this.@rerollFrame = -1;
        this.@picked = '';
    }

    @groovy.transform.PackageScope void clear() {
        this.cards.clear();
        this.@focused = 0;
        this.@bounds = new int[0];
    }

    @groovy.transform.PackageScope void add(final String id, final String title, final String description, final String icon, final String rarity, final String badge, final String stat) {
        this.cards.add(new Card(id, title, description, icon, rarity, badge, stat));
    }

    @groovy.transform.PackageScope int count() {
        return this.cards.size();
    }

    @groovy.transform.PackageScope boolean isOpen() {
        return this.opened;
    }

    @groovy.transform.PackageScope boolean rerolled(final long frame) {
        return this.rerollFrame == frame;
    }

    @groovy.transform.PackageScope boolean wasPicked(final long frame) {
        return this.pickedFrame == frame;
    }

    @groovy.transform.PackageScope boolean picked(final long frame, final String id) {
        return this.wasPicked(frame) && this.picked.equals(id);
    }

    @groovy.transform.PackageScope void open(final GDInstructionState state) {
        if (!this.opened && this.pause) {
            this.@previousScale = state.@timeScale;
            state.@timeScale = 0;
        }
        this.@opened = true;
        this.@lastFrame = state.frameIndex();
        this.@focused = 0;
    }

    @groovy.transform.PackageScope void close(final GDInstructionState state) {
        if (this.opened && this.pause) {
            state.@timeScale = this.previousScale;
        }
        this.@opened = false;
    }

    private void layout(final int width, final int height) {
        final int count = this.cards.size();
        final int length = 2 + 4 * (count + 1);
        if (this.bounds.length == length && this.bounds[0] == width && this.bounds[1] == height) {
            return;
        }
        this.@bounds = new int[length];
        this.bounds[0] = width;
        this.bounds[1] = height;
        final int gap = Math.min(this.spacing, Math.divideExact(width, (3 * (count + 1))));
        final int cardWidth = Math.divideExact((width - (count + 1) * gap), Math.max(1, count));
        for (int i = 0; i < count; i++) {
            final int start = 2 + 4 * i;
            this.bounds[start] = gap + i * (cardWidth + gap);
            this.bounds[start + 1] = Math.divideExact(height, 5);
            this.bounds[start + 2] = cardWidth;
            this.bounds[start + 3] = Math.divideExact(height * 3, 5);
        }
        this.bounds[length - 4] = Math.divideExact(width, 3);
        this.bounds[length - 3] = Math.divideExact(height * 5, 6);
        this.bounds[length - 2] = Math.divideExact(width, 3);
        this.bounds[length - 1] = Math.divideExact(height, 8);
    }

    @groovy.transform.PackageScope void input(final GDInstructionState state, final GDGameLayer layer) {
        final long frame = state.frameIndex();
        if (!this.opened || this.lastFrame == frame || this.cards.isEmpty() || !layer.isVisible()) {
            return;
        }
        this.@lastFrame = frame;
        this.layout(layer.@gdObject.@width, layer.@gdObject.@height);
        final int hit = state.titleHit(layer, this.bounds);
        final int count = this.cards.size();
        if (this.escape && state.justPressed('Escape')) {
            this.close(state);
            return;
        }
        int selection = hit;
        if (selection < 0) {
            for (int i = 0; i < Math.min(4, count); i++) {
                if (state.justPressed('Num' + (i + 1))) {
                    selection = i;
                    break;
                }
            }
        }
        if (this.rerolls > 0 && (hit == count || (selection < 0 && state.justPressed('r')))) {
            this.rerolls--;
            this.@rerollFrame = frame;
            return;
        }
        if (selection < 0) {
            if (state.justPressed('Right') || state.justPressed('d')) {
                this.@focused = (this.focused + 1) % count;
            } else if (state.justPressed('Left') || state.justPressed('a')) {
                this.@focused = (this.focused + count - 1) % count;
            }
            if (state.justPressed('Space') || state.justPressed('Return')) {
                selection = this.focused;
            }
        }
        if (selection >= 0 && selection < count) {
            this.@picked = this.cards.get(selection).@id;
            this.@pickedFrame = frame;
            this.close(state);
        }
    }

    private static void description(final Graphics graphics, final String text, final int center, final int y, final int width) {
        final Font font = graphics.getFont();
        int start = 0;
        for (int row = 0; row < 3 && start < text.length(); row++) {
            int end = text.length();
            while (end > start + 1 && font.stringWidth(text.substring(start, end)) > width) {
                end--;
            }
            if (end < text.length()) {
                final int space = text.lastIndexOf(((int) (' ' as char)), end);
                if (space > start) {
                    end = space;
                }
            }
            GDSettingsDialog.center(graphics, text.substring(start, end), center, y + row * font.getHeight());
            start = end;
            while (start < text.length() && text.charAt(start) == (' ' as char)) {
                start++;
            }
        }
    }

    public void paint(final Graphics graphics, final int x, final int y, final int width, final int height) {
        if (!this.opened || width <= 0 || height <= 0) {
            return;
        }
        this.layout(width, height);
        final Font font = graphics.getFont();
        final int color = graphics.getColor();
        try {
            if (this.darken) {
                GDSettingsDialog.box(graphics, x, y, width, height, 0x141a30);
            }
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, Math.divideExact(height, 16))));
            GDSettingsDialog.center(graphics, this.title, x + Math.divideExact(width, 2), y + Math.divideExact(height, 15));
            final Font regular = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, Math.divideExact(height, 30)));
            graphics.setFont(regular);
            GDSettingsDialog.center(graphics, this.subtitle, x + Math.divideExact(width, 2), y + Math.divideExact(height, 7));
            for (int i = 0; i < this.cards.size(); i++) {
                final Card card = this.cards.get(i);
                final int offset = 2 + 4 * i;
                final int left = x + this.bounds[offset];
                final int top = y + this.bounds[offset + 1];
                final int w = this.bounds[offset + 2];
                final int h = this.bounds[offset + 3];
                final int center = left + Math.divideExact(w, 2);
                GDSettingsDialog.box(graphics, left, top, w, h, i == this.focused ? 0xffffff : card.color());
                GDSettingsDialog.box(graphics, left + 4, top + 4, w - 8, h - 8, i == this.focused ? 0x394575 : 0x283253);
                GDSettingsDialog.text(graphics, (i + 1) + '  ' + card.@rarity, left + 14, top + Math.divideExact(h, 10), card.color());
                GDSettingsDialog.center(graphics, card.@badge, center, top + Math.divideExact(h, 4));
                graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(11, Math.min(Math.divideExact(w, 10), Math.divideExact(h, 13)))));
                GDSettingsDialog.center(graphics, card.@title, center, top + Math.divideExact(h * 2, 5));
                graphics.setFont(regular);
                GDUpgradePicker.description(graphics, card.@description, center, top + Math.divideExact(h * 11, 20), w - 26);
                GDSettingsDialog.center(graphics, card.@stat, center, top + Math.divideExact(h * 7, 8));
            }
            final int button = this.bounds.length - 4;
            GDSettingsDialog.box(graphics, x + this.bounds[button], y + this.bounds[button + 1], this.bounds[button + 2], this.bounds[button + 3], this.rerolls > 0 ? 0x395d90 : 0x3e4353);
            GDSettingsDialog.center(graphics, this.rerollText + ' (' + this.rerolls + ')', x + Math.divideExact(width, 2), y + this.bounds[button + 1] + Math.divideExact(this.bounds[button + 3], 2));
        } finally {
            graphics.setFont(font);
            graphics.setColor(color);
        }
    }

}


