// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Font = javax.microedition.lcdui.Font;
using Graphics = javax.microedition.lcdui.Graphics;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;

namespace org.allbinary.game.canvas;

// Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
public class GDUpgradePicker
{
    public static readonly GDUpgradePicker EMPTY = new GDUpgradePicker("", "", "", 0, 0, false, false, false);
    public class Card
    {
        public readonly string id;
        public readonly string title;
        public readonly string description;
        public readonly string icon;
        public readonly string rarity;
        public readonly string badge;
        public readonly string stat;
        public Card(string id, string title, string description, string icon, string rarity, string badge, string stat)
        {
            this.id = id;
            this.title = title;
            this.description = description;
            this.icon = icon;
            this.rarity = rarity;
            this.badge = badge;
            this.stat = stat;
        }

        public virtual int color()
        {
            if (string.Equals("Legendary", this.rarity, StringComparison.OrdinalIgnoreCase)) {
                return 0xffbd42;
            }
            if (string.Equals("Epic", this.rarity, StringComparison.OrdinalIgnoreCase)) {
                return 0xc48aff;
            }
            if (string.Equals("Rare", this.rarity, StringComparison.OrdinalIgnoreCase)) {
                return 0x61c9ff;
            }
            return 0x7be3b2;
        }

    }
    private readonly ArrayList<Card> cards = new ArrayList<Card>();
    private readonly string originalTitle;
    private readonly string originalSubtitle;
    private readonly string originalRerollText;
    private readonly int originalCount;
    private readonly int spacing;
    private readonly bool pause;
    private readonly bool darken;
    private readonly bool escape;
    private long lastFrame = unchecked(((long) (-1)));
    private long pickedFrame = unchecked(((long) (-1)));
    private long rerollFrame = unchecked(((long) (-1)));
    private string pickedField = "";
    private int focused = 0;
    private int[] bounds = new int[0];
    private bool opened = false;
    private double previousScale = 1.0;
    public string title;
    public string subtitle = null;
    public string rerollText = null;
    public int rerolls = 0;
    public GDUpgradePicker(string title, string subtitle, string rerollText, int rerolls, int spacing, bool pause, bool darken, bool escape)
    {
        this.originalTitle = title;
        this.originalSubtitle = subtitle;
        this.originalRerollText = rerollText;
        this.originalCount = Math.Max(0, rerolls);
        this.spacing = Math.Max(0, spacing);
        this.pause = pause;
        this.darken = darken;
        this.escape = escape;
        this.reset();
    }

    public virtual void reset()
    {
        this.clear();
        this.title = this.originalTitle;
        this.subtitle = this.originalSubtitle;
        this.rerollText = this.originalRerollText;
        this.rerolls = this.originalCount;
        this.opened = false;
        this.lastFrame = unchecked(((long) (-1)));
        this.pickedFrame = unchecked(((long) (-1)));
        this.rerollFrame = unchecked(((long) (-1)));
        this.pickedField = "";
    }

    public virtual void clear()
    {
        this.cards.clear();
        this.focused = 0;
        this.bounds = new int[0];
    }

    public virtual void add(string id, string title, string description, string icon, string rarity, string badge, string stat)
    {
        this.cards.add(new Card(id, title, description, icon, rarity, badge, stat));
    }

    public virtual int count()
    {
        return this.cards.size();
    }

    public virtual bool isOpen()
    {
        return this.opened;
    }

    public virtual bool rerolled(long frame)
    {
        return this.rerollFrame == frame;
    }

    public virtual bool wasPicked(long frame)
    {
        return this.pickedFrame == frame;
    }

    public virtual bool picked(long frame, string id)
    {
        return this.wasPicked(frame) && this.pickedField.Equals(id);
    }

    public virtual void open(GDInstructionState state)
    {
        if (!this.opened && this.pause) {
            this.previousScale = state.timeScale;
            state.timeScale = 0;
        }
        this.opened = true;
        this.lastFrame = state.frameIndex();
        this.focused = 0;
    }

    public virtual void close(GDInstructionState state)
    {
        if (this.opened && this.pause) {
            state.timeScale = this.previousScale;
        }
        this.opened = false;
    }

    private void layout(int width, int height)
    {
        int count = this.cards.size();
        int length = 2 + 4 * (count + 1);
        if (this.bounds.Length == length && this.bounds[0] == width && this.bounds[1] == height) {
            return;
        }
        this.bounds = new int[length];
        this.bounds[0] = width;
        this.bounds[1] = height;
        int gap = Math.Min(this.spacing, JavaOps.div(width, (3 * (count + 1))));
        int cardWidth = JavaOps.div((width - (count + 1) * gap), Math.Max(1, count));
        for (int i = 0; i < count; i++) {
            int start = 2 + 4 * i;
            this.bounds[start] = gap + i * (cardWidth + gap);
            this.bounds[start + 1] = height / 5;
            this.bounds[start + 2] = cardWidth;
            this.bounds[start + 3] = height * 3 / 5;
        }
        this.bounds[length - 4] = width / 3;
        this.bounds[length - 3] = height * 5 / 6;
        this.bounds[length - 2] = width / 3;
        this.bounds[length - 1] = height / 8;
    }

    public virtual void input(GDInstructionState state, GDGameLayer layer)
    {
        long frame = state.frameIndex();
        if (!this.opened || this.lastFrame == frame || this.cards.isEmpty() || !layer.isVisible()) {
            return;
        }
        this.lastFrame = frame;
        this.layout(layer.gdObject.width, layer.gdObject.height);
        int hit = state.titleHit(layer, this.bounds);
        int count = this.cards.size();
        if (this.escape && state.justPressed("Escape")) {
            this.close(state);
            return;
        }
        int selection = hit;
        if (selection < 0) {
            for (int i = 0; i < Math.Min(4, count); i++) {
                if (state.justPressed("Num" + (i + 1))) {
                    selection = i;
                    break;
                }
            }
        }
        if (this.rerolls > 0 && (hit == count || (selection < 0 && state.justPressed("r")))) {
            this.rerolls--;
            this.rerollFrame = frame;
            return;
        }
        if (selection < 0) {
            if (state.justPressed("Right") || state.justPressed("d")) {
                this.focused = JavaOps.rem((this.focused + 1), count);
            } else if (state.justPressed("Left") || state.justPressed("a")) {
                this.focused = JavaOps.rem((this.focused + count - 1), count);
            }
            if (state.justPressed("Space") || state.justPressed("Return")) {
                selection = this.focused;
            }
        }
        if (selection >= 0 && selection < count) {
            this.pickedField = this.cards.get(selection).id;
            this.pickedFrame = frame;
            this.close(state);
        }
    }

    private static void description(Graphics graphics, string text, int center, int y, int width)
    {
        Font font = graphics.getFont();
        int start = 0;
        for (int row = 0; row < 3 && start < text.Length; row++) {
            int end = text.Length;
            while (end > start + 1 && font.stringWidth(text.Substring(start, (end) - (start))) > width) {
                end--;
            }
            if (end < text.Length) {
                int space = text.lastIndexOf(' ', end);
                if (space > start) {
                    end = space;
                }
            }
            GDSettingsDialog.center(graphics, text.Substring(start, (end) - (start)), center, y + row * font.getHeight());
            start = end;
            while (start < text.Length && text[start] == ' ') {
                start++;
            }
        }
    }

    public virtual void paint(Graphics graphics, int x, int y, int width, int height)
    {
        if (!this.opened || width <= 0 || height <= 0) {
            return;
        }
        this.layout(width, height);
        Font font = graphics.getFont();
        int color = graphics.getColor();
        try {
            if (this.darken) {
                GDSettingsDialog.box(graphics, x, y, width, height, 0x141a30);
            }
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.Max(12, height / 16)));
            GDSettingsDialog.center(graphics, this.title, x + width / 2, y + height / 15);
            Font regular = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.Max(10, height / 30));
            graphics.setFont(regular);
            GDSettingsDialog.center(graphics, this.subtitle, x + width / 2, y + height / 7);
            for (int i = 0; i < this.cards.size(); i++) {
                Card card = this.cards.get(i);
                int offset = 2 + 4 * i;
                int left = x + this.bounds[offset];
                int top = y + this.bounds[offset + 1];
                int w = this.bounds[offset + 2];
                int h = this.bounds[offset + 3];
                int center = left + w / 2;
                GDSettingsDialog.box(graphics, left, top, w, h, (i == this.focused ? 0xffffff : card.color()));
                GDSettingsDialog.box(graphics, left + 4, top + 4, w - 8, h - 8, (i == this.focused ? 0x394575 : 0x283253));
                GDSettingsDialog.text(graphics, (i + 1) + "  " + JavaText.of(card.rarity), left + 14, top + h / 10, card.color());
                GDSettingsDialog.center(graphics, card.badge, center, top + h / 4);
                graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.Max(11, Math.Min(w / 10, h / 13))));
                GDSettingsDialog.center(graphics, card.title, center, top + h * 2 / 5);
                graphics.setFont(regular);
                GDUpgradePicker.description(graphics, card.description, center, top + h * 11 / 20, w - 26);
                GDSettingsDialog.center(graphics, card.stat, center, top + h * 7 / 8);
            }
            int button = this.bounds.Length - 4;
            GDSettingsDialog.box(graphics, x + this.bounds[button], y + this.bounds[button + 1], this.bounds[button + 2], this.bounds[button + 3], (this.rerolls > 0 ? 0x395d90 : 0x3e4353));
            GDSettingsDialog.center(graphics, JavaText.of(this.rerollText) + " (" + this.rerolls + ")", x + width / 2, y + this.bounds[button + 1] + this.bounds[button + 3] / 2);
        } finally {
            graphics.setFont(font);
            graphics.setColor(color);
        }
    }

}

