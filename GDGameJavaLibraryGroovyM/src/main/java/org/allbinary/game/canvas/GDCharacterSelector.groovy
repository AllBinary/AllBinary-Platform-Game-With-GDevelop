/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDWorldImage;

/** CharacterSelector carousel. The selected item is distinct from the currently focused card. */
@groovy.transform.CompileStatic
public final class GDCharacterSelector {
    public static final GDCharacterSelector EMPTY = new GDCharacterSelector(new String[0], new int[0], new String[0][]);

    private static final class Card {
        @groovy.transform.PackageScope final String id;

        @groovy.transform.PackageScope final String name;

        @groovy.transform.PackageScope final String description;

        @groovy.transform.PackageScope final String animation;

        @groovy.transform.PackageScope final int[] stats = new int[3];

        @groovy.transform.PackageScope GDWorldImage[] images = new GDWorldImage[0];

        @groovy.transform.PackageScope boolean locked;

        @groovy.transform.PackageScope int price;

        Card(final String id, final String name, final String description, final String animation) {
            this.@id = id;
            this.@name = name;
            this.@description = description;
            this.@animation = animation;
        }

    }

    private final ArrayList<Card> cards = new ArrayList<>();

    private final String[] labels;

    private final int[] bounds;

    private final String[][] animations;

    private int focused;

    private String selected = '';

    private String lockedChoice = '';

    private long selectedFrame = -1;

    private long lockedFrame = -1;

    private long inputFrame = -1;

    public GDCharacterSelector(final String[] labels, final int[] bounds, final String[][] animations) {
        this.@labels = labels;
        this.@bounds = bounds;
        this.@animations = animations;
    }

    public void reset() {
        this.cards.clear();
        this.@focused = 0;
        this.@selected = '';
        this.@lockedChoice = '';
        this.@selectedFrame = -1;
        this.@lockedFrame = -1;
        this.@inputFrame = -1;
    }

    private int find(final String id) {
        for (int index = 0; index < this.cards.size(); index++) {
            if (id.equals(this.cards.get(index).@id)) {
                return index;
            }
        }
        return -1;
    }

    private void add(final GDInstructionState state, final Card card) throws Exception {
        for (final String[] frames : this.animations) {
            if (frames.length > 1 && frames[0].equals(card.@animation)) {
                card.@images = new GDWorldImage[frames.length - 1];
                for (int i = 1; i < frames.length; i++) {
                    card.@images[i - 1] = state.worldImage(frames[i])[0];
                }
                break;
            }
        }
        final int index = this.find(card.@id);
        if (index < 0) {
            this.cards.add(card);
        } else {
            this.cards.set(index, card);
        }
    }

    private void confirm(final Card card, final long frame) {
        if (card.@locked) {
            this.@lockedChoice = card.@id;
            this.@lockedFrame = frame;
        } else {
            this.@selected = card.@id;
            this.@selectedFrame = frame;
        }
    }

    private void input(final GDInstructionState state, final GDGameLayer layer) {
        final long frame = state.frameIndex();
        if (this.inputFrame == frame || this.cards.isEmpty() || !layer.isVisible()) {
            return;
        }
        this.@inputFrame = frame;
        final int hit = state.titleHit(layer, this.bounds);
        if (hit == 0 || state.justPressed('Left') || state.justPressed('a')) {
            this.@focused = (this.focused + this.cards.size() - 1) % this.cards.size();
        } else if (hit == 1 || state.justPressed('Right') || state.justPressed('d')) {
            this.@focused = (this.focused + 1) % this.cards.size();
        }
        if (hit == 2 || state.justPressed('Return') || state.justPressed('Space') || state.justPressed('NumpadReturn')) {
            this.confirm(this.cards.get(this.focused), frame);
        }
    }

    @groovy.transform.PackageScope boolean process(final GDInstruction data, final GDGameLayer layer, final String operation) throws Exception {
        final long frame = data.@state.frameIndex();
        if ('WasItemSelected'.equals(operation) || 'WasLockedItemChosen'.equals(operation)) {
            this.input(data.@state, layer);
            return 'WasItemSelected'.equals(operation) ? this.selectedFrame == frame : this.lockedFrame == frame;
        }
        final String id = data.text(data.p(1));
        if ('AddItem'.equals(operation)) {
            this.add(data.@state, new Card(id, data.text(data.p(2)), data.text(data.p(3)), data.text(data.p(4))));
            return true;
        }
        final int index = this.find(id);
        if (index < 0) {
            return false;
        }
        final Card card = this.cards.get(index);
        switch (operation) {
            case 'SetItemStats':
                for (int i = 0; i < card.@stats.length; i++) {
                    card.@stats[i] = Math.max(0, Math.min(100, ((int) Math.round(data.n(i + 2)))));
                }
                break;
            case 'LockItem':
                card.@locked = 'yes'.equalsIgnoreCase(data.p(2)) || 'true'.equalsIgnoreCase(data.p(2));
                card.@price = ((int) data.n(3));
                break;
            case 'SelectItem':
                this.@selected = id;
                this.@focused = index;
                break;
            case 'FocusItem':
                this.@focused = index;
                break;
            case 'ChooseItem':
                this.confirm(card, frame);
                break;
            case 'IsItemLocked':
                return card.@locked;
            default:
                return false;
        }
        return true;
    }

    @groovy.transform.PackageScope String selected() {
        return this.selected;
    }

    @groovy.transform.PackageScope String lockedChoice() {
        return this.lockedChoice;
    }

    @groovy.transform.PackageScope String focused() {
        return this.cards.isEmpty() ? '' : this.cards.get(this.focused).@id;
    }

    private static void button(final Graphics g, final int[] bounds, final int index, final int x, final int y, final String label) {
        final int start = 2 + index * 4;
        final int left = x + bounds[start];
        final int top = y + bounds[start + 1];
        final int width = bounds[start + 2];
        final int height = bounds[start + 3];
        GDSettingsDialog.box(g, left, top, width, height, 0x3967a0);
        GDSettingsDialog.center(g, label, left + Math.divideExact(width, 2), top + Math.divideExact(height, 2));
    }

    public void paint(final Graphics g, final int x, final int y) {
        if (this.cards.isEmpty()) {
            return;
        }
        final Font original = g.getFont();
        final int color = g.getColor();
        try {
            final int center = x + Math.divideExact(this.bounds[0], 2);
            GDSettingsDialog.box(g, x, y, this.bounds[0], this.bounds[1], 0x14263e);
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 32));
            GDSettingsDialog.center(g, this.labels[0], center, y + 66);
            for (int delta = -1; delta <= 1; delta++) {
                if (Math.abs(delta) >= this.cards.size()) {
                    continue;
                }
                final Card card = this.cards.get(Math.floorMod(this.focused + delta, this.cards.size()));
                final int mid = center + delta * 258;
                final int top = y + 128 + 28 * Math.abs(delta);
                final int width = delta == 0 ? 268 : 190;
                final int height = delta == 0 ? 362 : 304;
                GDSettingsDialog.box(g, mid - Math.divideExact(width, 2) - 3, top - 3, width + 6, height + 6, delta == 0 ? 0xe9c064 : 0x344869);
                GDSettingsDialog.box(g, mid - Math.divideExact(width, 2), top, width, height, 0x223957);
                if (card.@images.length > 0) {
                    final GDWorldImage image = card.@images[((int) ((Math.divideExact(System.currentTimeMillis(), ((long) 120))) % card.@images.length))];
                    final int size = delta == 0 ? 128 : 92;
                    final int imageWidth = image.getSource().getWidth();
                    final int imageHeight = image.getSource().getHeight();
                    final int largest = Math.max(1, Math.max(imageWidth, imageHeight));
                    final int w = Math.divideExact(imageWidth * size, largest);
                    final int h = Math.divideExact(imageHeight * size, largest);
                    image.draw(g, mid - Math.divideExact(w, 2), top + 20 + Math.divideExact((size - h), 2), 0, w, h);
                }
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 21));
                GDSettingsDialog.center(g, card.@name, mid, top + height - 176);
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 15));
                GDSettingsDialog.center(g, card.@description, mid, top + height - 148);
                for (int i = 0; i < card.@stats.length; i++) {
                    final int row = top + height - 112 + 27 * i;
                    final int start = mid - Math.divideExact(width, 2) + 82;
                    GDSettingsDialog.center(g, this.labels[i + 1], mid - Math.divideExact(width, 2) + 44, row);
                    GDSettingsDialog.box(g, start, row - 5, width - 100, 10, 0x14263e);
                    GDSettingsDialog.box(g, start, row - 5, Math.divideExact((width - 100) * card.@stats[i], 100), 10, 0x50d6bc);
                }
                if (card.@locked || this.selected.equals(card.@id)) {
                    GDSettingsDialog.center(g, card.@locked ? this.labels[6] + ' ' + card.@price : this.labels[5], mid, top + height - 24);
                }
            }
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 23));
            GDCharacterSelector.button(g, this.bounds, 0, x, y, '<');
            GDCharacterSelector.button(g, this.bounds, 1, x, y, '>');
            GDCharacterSelector.button(g, this.bounds, 2, x, y, this.cards.get(this.focused).@locked ? this.labels[6] : this.labels[4]);
        } finally {
            g.setFont(original);
            g.setColor(color);
        }
    }

}


