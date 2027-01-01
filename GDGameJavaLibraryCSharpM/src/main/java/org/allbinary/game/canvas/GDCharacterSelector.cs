// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Font = javax.microedition.lcdui.Font;
using Graphics = javax.microedition.lcdui.Graphics;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDWorldImage = org.allbinary.game.layer.GDWorldImage;

namespace org.allbinary.game.canvas;

// CharacterSelector carousel. The selected item is distinct from the currently focused card. 
public class GDCharacterSelector
{
    public static readonly GDCharacterSelector EMPTY = new GDCharacterSelector(new string[0], new int[0], new string[0][]);
    public class Card
    {
        public readonly string id;
        public readonly string name;
        public readonly string description;
        public readonly string animation;
        public readonly int[] stats = new int[3];
        public GDWorldImage[] images = new GDWorldImage[0];
        public bool locked = false;
        public int price = 0;
        public Card(string id, string name, string description, string animation)
        {
            this.id = id;
            this.name = name;
            this.description = description;
            this.animation = animation;
        }

    }
    private readonly ArrayList<Card> cards = new ArrayList<Card>();
    private readonly string[] labels;
    private readonly int[] bounds;
    private readonly string[][] animations;
    private int focusedField = 0;
    private string selectedField = "";
    private string lockedChoiceField = "";
    private long selectedFrame = unchecked(((long) (-1)));
    private long lockedFrame = unchecked(((long) (-1)));
    private long inputFrame = unchecked(((long) (-1)));
    public GDCharacterSelector(string[] labels, int[] bounds, string[][] animations)
    {
        this.labels = labels;
        this.bounds = bounds;
        this.animations = animations;
    }

    public virtual void reset()
    {
        this.cards.clear();
        this.focusedField = 0;
        this.selectedField = "";
        this.lockedChoiceField = "";
        this.selectedFrame = unchecked(((long) (-1)));
        this.lockedFrame = unchecked(((long) (-1)));
        this.inputFrame = unchecked(((long) (-1)));
    }

    private int find(string id)
    {
        for (int index = 0; index < this.cards.size(); index++) {
            if (id.Equals(this.cards.get(index).id)) {
                return index;
            }
        }
        return -1;
    }

    // throws Exception
    private void add(GDInstructionState state, Card card)
    {
        foreach (string[] frames in this.animations) {
            if (frames.Length > 1 && frames[0].Equals(card.animation)) {
                card.images = new GDWorldImage[frames.Length - 1];
                for (int i = 1; i < frames.Length; i++) {
                    card.images[i - 1] = state.worldImage(frames[i])[0];
                }
                break;
            }
        }
        int index = this.find(card.id);
        if (index < 0) {
            this.cards.add(card);
        } else {
            this.cards.set(index, card);
        }
    }

    private void confirm(Card card, long frame)
    {
        if (card.locked) {
            this.lockedChoiceField = card.id;
            this.lockedFrame = frame;
        } else {
            this.selectedField = card.id;
            this.selectedFrame = frame;
        }
    }

    private void input(GDInstructionState state, GDGameLayer layer)
    {
        long frame = state.frameIndex();
        if (this.inputFrame == frame || this.cards.isEmpty() || !layer.isVisible()) {
            return;
        }
        this.inputFrame = frame;
        int hit = state.titleHit(layer, this.bounds);
        if (hit == 0 || state.justPressed("Left") || state.justPressed("a")) {
            this.focusedField = JavaOps.rem((this.focusedField + this.cards.size() - 1), this.cards.size());
        } else if (hit == 1 || state.justPressed("Right") || state.justPressed("d")) {
            this.focusedField = JavaOps.rem((this.focusedField + 1), this.cards.size());
        }
        if (hit == 2 || state.justPressed("Return") || state.justPressed("Space") || state.justPressed("NumpadReturn")) {
            this.confirm(this.cards.get(this.focusedField), frame);
        }
    }

    // throws Exception
    public virtual bool process(GDInstruction data, GDGameLayer layer, string operation)
    {
        long frame = data.state.frameIndex();
        if ("WasItemSelected".Equals(operation) || "WasLockedItemChosen".Equals(operation)) {
            this.input(data.state, layer);
            return ("WasItemSelected".Equals(operation) ? this.selectedFrame == frame : this.lockedFrame == frame);
        }
        string id = data.text(data.p(1));
        if ("AddItem".Equals(operation)) {
            this.add(data.state, new Card(id, data.text(data.p(2)), data.text(data.p(3)), data.text(data.p(4))));
            return true;
        }
        int index = this.find(id);
        if (index < 0) {
            return false;
        }
        Card card = this.cards.get(index);
        switch (operation) {
            case "SetItemStats":
                for (int i = 0; i < card.stats.Length; i++) {
                    card.stats[i] = Math.Max(0, Math.Min(100, ((int) global::java.lang.JavaMath.round(data.n(i + 2)))));
                }
                break;
            case "LockItem":
                card.locked = string.Equals("yes", data.p(2), StringComparison.OrdinalIgnoreCase) || string.Equals("true", data.p(2), StringComparison.OrdinalIgnoreCase);
                card.price = ((int) data.n(3));
                break;
            case "SelectItem":
                this.selectedField = id;
                this.focusedField = index;
                break;
            case "FocusItem":
                this.focusedField = index;
                break;
            case "ChooseItem":
                this.confirm(card, frame);
                break;
            case "IsItemLocked":
                return card.locked;
            default:
                return false;
        }
        return true;
    }

    public virtual string selected()
    {
        return this.selectedField;
    }

    public virtual string lockedChoice()
    {
        return this.lockedChoiceField;
    }

    public virtual string focused()
    {
        return (this.cards.isEmpty() ? "" : this.cards.get(this.focusedField).id);
    }

    private static void button(Graphics g, int[] bounds, int index, int x, int y, string label)
    {
        int start = 2 + index * 4;
        int left = x + bounds[start];
        int top = y + bounds[start + 1];
        int width = bounds[start + 2];
        int height = bounds[start + 3];
        GDSettingsDialog.box(g, left, top, width, height, 0x3967a0);
        GDSettingsDialog.center(g, label, left + width / 2, top + height / 2);
    }

    public virtual void paint(Graphics g, int x, int y)
    {
        if (this.cards.isEmpty()) {
            return;
        }
        Font original = g.getFont();
        int color = g.getColor();
        try {
            int center = x + this.bounds[0] / 2;
            GDSettingsDialog.box(g, x, y, this.bounds[0], this.bounds[1], 0x14263e);
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 32));
            GDSettingsDialog.center(g, this.labels[0], center, y + 66);
            for (int delta = -1; delta <= 1; delta++) {
                if (JavaOps.abs(delta) >= this.cards.size()) {
                    continue;
                }
                Card card = this.cards.get(global::java.lang.JavaMath.floorMod(this.focusedField + delta, this.cards.size()));
                int mid = center + delta * 258;
                int top = y + 128 + 28 * JavaOps.abs(delta);
                int width = (delta == 0 ? 268 : 190);
                int height = (delta == 0 ? 362 : 304);
                GDSettingsDialog.box(g, mid - width / 2 - 3, top - 3, width + 6, height + 6, (delta == 0 ? 0xe9c064 : 0x344869));
                GDSettingsDialog.box(g, mid - width / 2, top, width, height, 0x223957);
                if (card.images.Length > 0) {
                    GDWorldImage image = card.images[((int) (JavaOps.rem((DateTimeOffset.Now.ToUnixTimeMilliseconds() / 120), card.images.Length)))];
                    int size = (delta == 0 ? 128 : 92);
                    int imageWidth = image.getSource().getWidth();
                    int imageHeight = image.getSource().getHeight();
                    int largest = Math.Max(1, Math.Max(imageWidth, imageHeight));
                    int w = JavaOps.div(imageWidth * size, largest);
                    int h = JavaOps.div(imageHeight * size, largest);
                    image.draw(g, mid - w / 2, top + 20 + (size - h) / 2, 0, w, h);
                }
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 21));
                GDSettingsDialog.center(g, card.name, mid, top + height - 176);
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 15));
                GDSettingsDialog.center(g, card.description, mid, top + height - 148);
                for (int i = 0; i < card.stats.Length; i++) {
                    int row = top + height - 112 + 27 * i;
                    int start = mid - width / 2 + 82;
                    GDSettingsDialog.center(g, this.labels[i + 1], mid - width / 2 + 44, row);
                    GDSettingsDialog.box(g, start, row - 5, width - 100, 10, 0x14263e);
                    GDSettingsDialog.box(g, start, row - 5, (width - 100) * card.stats[i] / 100, 10, 0x50d6bc);
                }
                if (card.locked || this.selectedField.Equals(card.id)) {
                    GDSettingsDialog.center(g, (card.locked ? JavaText.of(this.labels[6]) + " " + JavaText.of(card.price) : this.labels[5]), mid, top + height - 24);
                }
            }
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 23));
            GDCharacterSelector.button(g, this.bounds, 0, x, y, "<");
            GDCharacterSelector.button(g, this.bounds, 1, x, y, ">");
            GDCharacterSelector.button(g, this.bounds, 2, x, y, (this.cards.get(this.focusedField).locked ? this.labels[6] : this.labels[4]));
        } finally {
            g.setFont(original);
            g.setColor(color);
        }
    }

}

