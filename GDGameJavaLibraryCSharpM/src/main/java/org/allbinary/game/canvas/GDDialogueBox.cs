// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Font = javax.microedition.lcdui.Font;
using Graphics = javax.microedition.lcdui.Graphics;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;

namespace org.allbinary.game.canvas;

// Local queued dialogue and choices. The event sheet owns the results of each choice. 
public class GDDialogueBox
{
    public static readonly GDDialogueBox EMPTY = new GDDialogueBox(0, false, false, false, false, false, false, false, "", 0, new int[0]);
    public class Line
    {
        internal readonly string speaker;
        internal readonly string body;
        internal readonly string portrait;
        public Line(string speaker, string body, string portrait)
        {
            this.speaker = speaker;
            this.body = body;
            this.portrait = portrait;
        }

    }
    private readonly ArrayList<Line> lines = new ArrayList<Line>();
    private readonly ArrayList<string> ids = new ArrayList<string>();
    private readonly ArrayList<string> labels = new ArrayList<string>();
    private readonly ArrayList<int?> starts = new ArrayList<int?>();
    private readonly ArrayList<int?> ends = new ArrayList<int?>();
    private readonly double initialSpeed;
    private readonly bool openOnAdd;
    private readonly bool anywhere;
    private readonly bool initialPause;
    private readonly bool escape;
    private readonly bool initialPortrait;
    private readonly bool closeAtEnd;
    private readonly bool controls;
    private readonly string widthMode;
    private readonly int spacing;
    private readonly int[] style;
    private int[] bounds = new int[0];
    private int current = 0;
    private int focused = 0;
    private double speed = 0.0;
    private double revealed = 0.0;
    private double priorScale = 1.0;
    private bool openField = false;
    private bool pause = false;
    private bool portraitField;
    private bool pendingClose = false;
    private bool layoutDirty = false;
    private string pickedField = "";
    private long inputFrame = unchecked(((long) (-1)));
    private long openedFrame = unchecked(((long) (-1)));
    private long pickedFrame = unchecked(((long) (-1)));
    private long advancedFrame = unchecked(((long) (-1)));
    private long typedFrame = unchecked(((long) (-1)));
    private long finishedFrame = unchecked(((long) (-1)));
    public GDDialogueBox(double speed, bool openOnAdd, bool anywhere, bool pause, bool escape, bool portrait, bool closeAtEnd, bool controls, string widthMode, int spacing, int[] style)
    {
        this.initialSpeed = speed;
        this.openOnAdd = openOnAdd;
        this.anywhere = anywhere;
        this.initialPause = pause;
        this.escape = escape;
        this.initialPortrait = portrait;
        this.closeAtEnd = closeAtEnd;
        this.controls = controls;
        this.widthMode = widthMode;
        this.spacing = spacing;
        this.style = style;
        this.reset();
    }

    public virtual void reset()
    {
        this.clear();
        this.openField = false;
        this.pause = this.initialPause;
        this.portraitField = this.initialPortrait;
        this.speed = this.initialSpeed;
        this.inputFrame = unchecked(((long) (-1)));
        this.openedFrame = unchecked(((long) (-1)));
        this.pickedFrame = unchecked(((long) (-1)));
        this.finishedFrame = unchecked(((long) (-1)));
        this.advancedFrame = unchecked(((long) (-1)));
        this.typedFrame = unchecked(((long) (-1)));
        this.pickedField = "";
    }

    public virtual void clear()
    {
        this.lines.clear();
        this.ids.clear();
        this.labels.clear();
        this.current = 0;
        this.focused = 0;
        this.revealed = 0.0;
        this.layoutDirty = true;
        this.bounds = new int[0];
    }

    public virtual void setPause(GDInstructionState state, bool pause)
    {
        if (this.openField && this.pause != pause) {
            if (pause) {
                this.priorScale = state.timeScale;
                state.timeScale = 0;
            } else {
                state.timeScale = this.priorScale;
            }
        }
        this.pause = pause;
    }

    public virtual void setPortrait(bool portrait)
    {
        this.portraitField = portrait;
        this.layoutDirty = true;
    }

    public virtual void setSpeed(double speed)
    {
        this.speed = speed;
        if (speed <= 0.0) {
            this.skip();
        }
    }

    public virtual void open(GDInstructionState state)
    {
        if (!this.openField && this.pause) {
            this.priorScale = state.timeScale;
            state.timeScale = 0;
        }
        this.openField = true;
        this.openedFrame = state.frameIndex();
        this.inputFrame = this.openedFrame;
        this.pendingClose = false;
        this.current = 0;
        this.loadLine();
    }

    public virtual void close(GDInstructionState state)
    {
        if (this.openField && this.pause) {
            state.timeScale = this.priorScale;
        }
        this.openField = false;
        this.pendingClose = false;
    }

    public virtual void addLine(GDInstructionState state, string speaker, string body, string portrait, bool replace)
    {
        if (replace) {
            this.clear();
        }
        this.lines.add(new Line(speaker, body, portrait));
        this.pendingClose = false;
        if (!this.openField && (this.openOnAdd || replace)) {
            this.open(state);
        } else if (this.lines.size() == 1) {
            this.loadLine();
        }
    }

    public virtual void addChoice(string id, string label)
    {
        this.ids.add(id);
        this.labels.add(label);
        this.layoutDirty = true;
    }

    private void loadLine()
    {
        this.focused = 0;
        this.revealed = 0.0;
        this.layoutDirty = true;
        if (this.speed <= 0.0) {
            this.skip();
        }
    }

    public virtual void skip()
    {
        if (this.current < this.lines.size()) {
            this.revealed = ((double) this.lines.get(this.current).body.length());
        }
    }

    public virtual bool typing()
    {
        return this.openField && this.current < this.lines.size() && this.revealed < ((double) this.lines.get(this.current).body.length());
    }

    public virtual bool waiting()
    {
        return this.openField && !this.typing() && this.current + 1 == this.lines.size() && !this.ids.isEmpty();
    }

    public virtual bool isOpen()
    {
        return this.openField;
    }

    public virtual bool finished(long frame)
    {
        return this.finishedFrame == frame;
    }

    public virtual bool advanced(long frame)
    {
        return this.advancedFrame == frame;
    }

    public virtual bool typed(long frame)
    {
        return this.typedFrame == frame;
    }

    public virtual bool chose(long frame)
    {
        return this.pickedFrame == frame;
    }

    public virtual string picked(long frame)
    {
        return (this.chose(frame) ? this.pickedField : "");
    }

    public virtual string focusedChoice()
    {
        return (this.waiting() ? this.ids.get(this.focused) : "");
    }

    public virtual string speaker()
    {
        return (this.lines.isEmpty() ? "" : this.lines.get(this.current).speaker);
    }

    public virtual string portrait()
    {
        return (this.lines.isEmpty() ? "" : this.lines.get(this.current).portrait);
    }

    public virtual int lineIndex()
    {
        return this.current;
    }

    public virtual int lineCount()
    {
        return this.lines.size();
    }

    public virtual void advance(GDInstructionState state)
    {
        if (!this.openField || this.lines.isEmpty()) {
            return;
        }
        if (this.typing()) {
            this.skip();
        } else if (this.waiting()) {
            this.pickedField = this.ids.get(this.focused);
            this.pickedFrame = state.frameIndex();
            this.clear();
            this.pendingClose = this.closeAtEnd;
        } else if (this.current + 1 < this.lines.size()) {
            this.current++;
            this.advancedFrame = state.frameIndex();
            this.loadLine();
        } else {
            this.finishedFrame = state.frameIndex();
            this.clear();
            if (this.closeAtEnd) {
                this.close(state);
            }
        }
    }

    public virtual void input(GDInstructionState state, GDGameLayer layer)
    {
        long frame = state.frameIndex();
        if (!this.openField || this.inputFrame == frame) {
            return;
        }
        this.inputFrame = frame;
        if (this.pendingClose) {
            this.close(state);
            return;
        }
        if (this.typing()) {
            int before = ((int) this.revealed);
            this.revealed = Math.Min(this.lines.get(this.current).body.length(), this.revealed + this.speed * state.dialogueDelta);
            if (((int) this.revealed) > before) {
                this.typedFrame = frame;
            }
        }
        if (!this.controls || !layer.isVisible() || !state.layerVisible(layer.gdObject.gdLayerName) || frame - this.openedFrame < 2L) {
            return;
        }
        if (this.escape && state.justPressed("Escape")) {
            this.close(state);
            return;
        }
        if (this.waiting()) {
            if (this.bounds.Length != 2 + 4 * this.ids.size()) {
                this.choiceBounds(layer.getYP(), new int[0]);
            }
            int hit = state.titleHit(layer, this.bounds);
            if (hit >= 0) {
                this.focused = hit;
                this.advance(state);
                return;
            }
            if (state.justPressed("Up") || state.justPressed("w")) {
                this.focused = JavaOps.rem((this.focused + this.ids.size() - 1), this.ids.size());
            } else if (state.justPressed("Down") || state.justPressed("s")) {
                this.focused = JavaOps.rem((this.focused + 1), this.ids.size());
            }
        } else if ((this.anywhere ? state.hasDialogueClick() : state.clicked(layer))) {
            this.advance(state);
            return;
        }
        if (state.justPressed("Space") || state.justPressed("Return")) {
            this.advance(state);
        }
    }

    private const int WIDTH = 0;
    private const int HEIGHT = 1;
    private const int BODY_LEFT = 2;
    private const int BODY_TOP = 3;
    private const int BODY_WIDTH = 4;
    private const int FULL_LEFT = 5;
    private const int BUTTON_WIDTH = 6;
    private const int BUTTON_HEIGHT = 7;
    private const int SIDE_MARGIN = 8;
    private const int MINIMUM_WIDTH = 9;
    private const int GAP = 10;
    private void choiceBounds(int originY, int[] measured)
    {
        int width = this.style[GDDialogueBox.WIDTH];
        int height = this.style[GDDialogueBox.HEIGHT];
        int margin = this.style[GDDialogueBox.SIDE_MARGIN];
        int h = this.style[GDDialogueBox.BUTTON_HEIGHT];
        int stack = this.ids.size() * (h + this.spacing) - this.spacing;
        int gap = this.style[GDDialogueBox.GAP];
        int top = (originY >= stack + gap + 8 ? -stack - gap : height + gap);
        int[] shape = new int[2 + 4 * this.ids.size()];
        shape[0] = width;
        shape[1] = height;
        int widest = 0;
        foreach (int label in measured) {
            widest = Math.Max(widest, label);
        }
        for (int i = 0; i < this.ids.size(); i++) {
            int w = this.style[GDDialogueBox.BUTTON_WIDTH];
            if (i < measured.Length && this.widthMode.startsWith("Fit to")) {
                int text = (this.widthMode.Equals("Fit to each label") ? measured[i] : widest);
                w = Math.Min(width - 2 * margin, Math.Max(this.style[GDDialogueBox.MINIMUM_WIDTH], text + h));
            }
            int start = 2 + i * 4;
            shape[start] = width - margin - w;
            shape[start + 1] = top + i * (h + this.spacing);
            shape[start + 2] = w;
            shape[start + 3] = h;
        }
        this.bounds = shape;
    }

    private void layoutBodyText(string text, Font font, int width)
    {
        this.starts.clear();
        this.ends.clear();
        int first = 0;
        while (first < text.Length) {
            int end = first;
            int space = -1;
            while (end < text.Length && text[end] != '\n') {
                if (end > first && font.stringWidth(text.Substring(first, (end + 1) - (first))) > width) {
                    break;
                }
                if (text[end] == ' ') {
                    space = end;
                }
                end++;
            }
            if (end < text.Length && text[end] != '\n' && space > first) {
                end = space;
            }
            this.starts.add(first);
            this.ends.add(end);
            first = end;
            while (first < text.Length && text[first] == ' ') {
                first++;
            }
            if (first < text.Length && text[first] == '\n') {
                first++;
            }
        }
    }

    public virtual void paint(Graphics graphics, int x, int y, int width, int height)
    {
        if (!this.openField || this.lines.isEmpty() || width <= 0 || height <= 0) {
            return;
        }
        Line line = this.lines.get(this.current);
        Font previous = graphics.getFont();
        int color = graphics.getColor();
        double sx = ((double) width) / ((double) this.style[GDDialogueBox.WIDTH]);
        double sy = ((double) height) / ((double) this.style[GDDialogueBox.HEIGHT]);
        bool hasPortrait = this.portraitField && !line.portrait.isEmpty() && this.style[GDDialogueBox.FULL_LEFT] < this.style[GDDialogueBox.BODY_LEFT];
        int left = (hasPortrait ? this.style[GDDialogueBox.BODY_LEFT] : this.style[GDDialogueBox.FULL_LEFT]);
        int textWidth = Math.Max(1, ((int) (((double) (this.style[GDDialogueBox.BODY_WIDTH] + this.style[GDDialogueBox.BODY_LEFT] - left)) * sx)));
        int top = y + ((int) (((double) this.style[GDDialogueBox.BODY_TOP]) * sy));
        int accent = (this.style[GDDialogueBox.WIDTH] > 800 ? 0x296451 : 0x246181);
        try {
            Font normal = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.Max(10, height / 11));
            Font bold = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.Max(10, height / 11));
            if (this.layoutDirty) {
                this.layoutBodyText(line.body, normal, textWidth);
                int[] widths = new int[this.labels.size()];
                for (int i_swtLocal0 = 0; i_swtLocal0 < widths.Length; i_swtLocal0++) {
                    widths[i_swtLocal0] = ((int) Math.Ceiling(bold.stringWidth(this.labels.get(i_swtLocal0)) / sx));
                }
                this.choiceBounds(((int) (((double) y) / sy)), widths);
                this.layoutDirty = false;
            }
            GDSettingsDialog.box(graphics, x, y + height / 8, width, height * 7 / 8, accent);
            GDSettingsDialog.box(graphics, x + 4, y + height / 8 + 4, width - 8, height * 7 / 8 - 8, 0x162338);
            graphics.setFont(bold);
            if (!line.speaker.isEmpty()) {
                int plate = Math.Min(width * 4 / 5, Math.Max(width / 4, bold.stringWidth(line.speaker) + 40));
                GDSettingsDialog.box(graphics, x + width / 16, y, plate, height / 4, accent);
                GDSettingsDialog.center(graphics, line.speaker, x + width / 16 + plate / 2, y + height / 8);
            }
            if (hasPortrait) {
                int inset = x + ((int) (((double) this.style[GDDialogueBox.FULL_LEFT]) * sx));
                int size = ((int) (((double) (left - this.style[GDDialogueBox.FULL_LEFT])) * sx)) - 14;
                GDSettingsDialog.box(graphics, inset, top, size, size, accent);
                GDSettingsDialog.center(graphics, line.portrait, inset + size / 2, top + size / 2);
            }
            graphics.setFont(normal);
            for (int i_swtLocal1 = 0; i_swtLocal1 < this.starts.size(); i_swtLocal1++) {
                int start_swtLocal3 = ((int) this.starts.get(i_swtLocal1));
                int end = Math.Min(((int) this.ends.get(i_swtLocal1)), ((int) this.revealed));
                if (end <= start_swtLocal3) {
                    continue;
                }
                GDSettingsDialog.text(graphics, line.body.substring(start_swtLocal3, end), x + ((int) (((double) left) * sx)), JavaOps.plus(top + i_swtLocal1 * normal.getHeight(), normal.getHeight() / 2), 0xffffff);
            }
            if (this.waiting()) {
                graphics.setFont(bold);
                for (int i_swtLocal2 = 0; i_swtLocal2 < this.ids.size(); i_swtLocal2++) {
                    int start_swtLocal4 = 2 + 4 * i_swtLocal2;
                    int bx = x + ((int) (((double) this.bounds[start_swtLocal4]) * sx));
                    int by = y + ((int) (((double) this.bounds[start_swtLocal4 + 1]) * sy));
                    int w = ((int) (((double) this.bounds[start_swtLocal4 + 2]) * sx));
                    int h = ((int) (((double) this.bounds[start_swtLocal4 + 3]) * sy));
                    GDSettingsDialog.box(graphics, bx, by, w, h, (i_swtLocal2 == this.focused ? 0x8c5b26 : accent));
                    GDSettingsDialog.center(graphics, this.labels.get(i_swtLocal2), bx + w / 2, by + h / 2);
                }
            } else if (!this.typing()) {
                GDSettingsDialog.text(graphics, ">", x + width - 46, y + height - 34, 0xffdc84);
            }
        } finally {
            graphics.setFont(previous);
            graphics.setColor(color);
        }
    }

}

