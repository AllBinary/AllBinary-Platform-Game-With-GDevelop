// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDDialogueBox;

import jall;
static import java_util_ArrayList;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_canvas_GDInstructionState;
static import org_allbinary_game_canvas_GDSettingsDialog;

//Local queued dialogue and choices. The event sheet owns the results of each choice.
final class GDDialogueBox : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    alias GDSettingsDialog = org_allbinary_game_canvas_GDSettingsDialog.GDSettingsDialog;
    private ArrayList lines; alias lines_jfield = lines;
    private ArrayList ids; alias ids_jfield = ids;
    private ArrayList labels; alias labels_jfield = labels;
    private ArrayList starts; alias starts_jfield = starts;
    private ArrayList ends; alias ends_jfield = ends;
    private double initialSpeed = 0; alias initialSpeed_jfield = initialSpeed;
    private bool openOnAdd; alias openOnAdd_jfield = openOnAdd;
    private bool anywhere; alias anywhere_jfield = anywhere;
    private bool initialPause; alias initialPause_jfield = initialPause;
    private bool escape; alias escape_jfield = escape;
    private bool initialPortrait; alias initialPortrait_jfield = initialPortrait;
    private bool closeAtEnd; alias closeAtEnd_jfield = closeAtEnd;
    private bool controls; alias controls_jfield = controls;
    private string widthMode; alias widthMode_jfield = widthMode;
    private int spacing; alias spacing_jfield = spacing;
    private int[] style; alias style_jfield = style;
    private int[] bounds; alias bounds_jfield = bounds;
    private int current; alias current_jfield = current;
    private int focused; alias focused_jfield = focused;
    private double speed = 0; alias speed_jfield = speed;
    private double revealed = 0; alias revealed_jfield = revealed;
    private double priorScale = 1.0; alias priorScale_jfield = priorScale;
    private bool open_jfield;
    private bool pause; alias pause_jfield = pause;
    private bool portrait_jfield;
    private bool pendingClose; alias pendingClose_jfield = pendingClose;
    private bool layoutDirty; alias layoutDirty_jfield = layoutDirty;
    private string picked_jfield = "";
    private long inputFrame = cast(long) (-1); alias inputFrame_jfield = inputFrame;
    private long openedFrame = cast(long) (-1); alias openedFrame_jfield = openedFrame;
    private long pickedFrame = cast(long) (-1); alias pickedFrame_jfield = pickedFrame;
    private long advancedFrame = cast(long) (-1); alias advancedFrame_jfield = advancedFrame;
    private long typedFrame = cast(long) (-1); alias typedFrame_jfield = typedFrame;
    private long finishedFrame = cast(long) (-1); alias finishedFrame_jfield = finishedFrame;
    private static __gshared GDDialogueBox jcell_EMPTY;
    static ref GDDialogueBox EMPTY() { jclinit(); return jcell_EMPTY; }
    enum int WIDTH = 0;
    enum int HEIGHT = 1;
    enum int BODY_LEFT = 2;
    enum int BODY_TOP = 3;
    enum int BODY_WIDTH = 4;
    enum int FULL_LEFT = 5;
    enum int BUTTON_WIDTH = 6;
    enum int BUTTON_HEIGHT = 7;
    enum int SIDE_MARGIN = 8;
    enum int MINIMUM_WIDTH = 9;
    enum int GAP = 10;
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDDialogueBox(0, false, false, false, false, false, false, false, "", 0, jnewArray!(int[])(0));
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDDialogueBox()
{
    this.lines = new ArrayList();
    this.ids = new ArrayList();
    this.labels = new ArrayList();
    this.starts = new ArrayList();
    this.ends = new ArrayList();
    this.bounds = jnewArray!(int[])(0);
}
    

    this(double speed, bool openOnAdd, bool anywhere, bool pause, bool escape, bool portrait, bool closeAtEnd, bool controls, string widthMode, int spacing, int[] style)
    {
        this.jfields_GDDialogueBox();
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
    

    void reset()
    {
        this.clear();
        this.open_jfield = false;
        this.pause = this.initialPause;
        this.portrait_jfield = this.initialPortrait;
        this.speed = this.initialSpeed;
        this.inputFrame = cast(long) (-1);
        this.openedFrame = cast(long) (-1);
        this.pickedFrame = cast(long) (-1);
        this.finishedFrame = cast(long) (-1);
        this.advancedFrame = cast(long) (-1);
        this.typedFrame = cast(long) (-1);
        this.picked_jfield = "";
    }
    

    void clear()
    {
        this.lines.clear();
        this.ids.clear();
        this.labels.clear();
        this.current = 0;
        this.focused_jfield = 0;
        this.revealed = 0.0;
        this.layoutDirty = true;
        this.bounds = jnewArray!(int[])(0);
    }
    

    void setPause(GDInstructionState state, bool pause)
    {
        if (this.open_jfield && this.pause != pause) {
            if (pause) {
                this.priorScale = state.timeScale;
                state.timeScale = 0.0;
            } else {
                state.timeScale = this.priorScale;
            }
        }
        this.pause = pause;
    }
    

    void setPortrait(bool portrait)
    {
        this.portrait_jfield = portrait;
        this.layoutDirty = true;
    }
    

    void setSpeed(double speed)
    {
        this.speed = speed;
        if (speed <= 0.0) {
            this.skip();
        }
    }
    

    void open(GDInstructionState state)
    {
        if (!this.open_jfield && this.pause) {
            this.priorScale = state.timeScale;
            state.timeScale = 0.0;
        }
        this.open_jfield = true;
        this.openedFrame = state.frameIndex();
        this.inputFrame = this.openedFrame;
        this.pendingClose = false;
        this.current = 0;
        this.loadLine();
    }
    

    void close(GDInstructionState state)
    {
        if (this.open_jfield && this.pause) {
            state.timeScale = this.priorScale;
        }
        this.open_jfield = false;
        this.pendingClose = false;
    }
    

    void addLine(GDInstructionState state, string speaker, string body_, string portrait, bool replace)
    {
        if (replace) {
            this.clear();
        }
        this.lines.add(new GDDialogueBox.Line(speaker, body_, portrait));
        this.pendingClose = false;
        if (!this.open_jfield && (this.openOnAdd || replace)) {
            this.open(state);
        } else if (this.lines.size() == 1) {
            this.loadLine();
        }
    }
    

    void addChoice(string id, string label)
    {
        this.ids.add(jbox(id));
        this.labels.add(jbox(label));
        this.layoutDirty = true;
    }
    

    private void loadLine()
    {
        this.focused_jfield = 0;
        this.revealed = 0.0;
        this.layoutDirty = true;
        if (this.speed <= 0.0) {
            this.skip();
        }
    }
    

    void skip()
    {
        if (this.current < this.lines.size()) {
            this.revealed = cast(double) (jlength((jcast!(GDDialogueBox.Line)(this.lines.get(this.current))).body_));
        }
    }
    

    bool typing()
    {
        return this.open_jfield && this.current < this.lines.size() && this.revealed < cast(double) (jlength((jcast!(GDDialogueBox.Line)(this.lines.get(this.current))).body_));
    }
    

    bool waiting()
    {
        return this.open_jfield && !this.typing() && this.current + 1 == this.lines.size() && !this.ids.isEmpty();
    }
    

    bool isOpen()
    {
        return this.open_jfield;
    }
    

    bool finished(long frame)
    {
        return this.finishedFrame == frame;
    }
    

    bool advanced(long frame)
    {
        return this.advancedFrame == frame;
    }
    

    bool typed(long frame)
    {
        return this.typedFrame == frame;
    }
    

    bool chose(long frame)
    {
        return this.pickedFrame == frame;
    }
    

    string picked(long frame)
    {
        return (this.chose(frame) ? this.picked_jfield : "");
    }
    

    string focusedChoice()
    {
        return (this.waiting() ? (jstringOf(this.ids.get(this.focused_jfield))) : "");
    }
    

    string speaker()
    {
        return (this.lines.isEmpty() ? "" : (jcast!(GDDialogueBox.Line)(this.lines.get(this.current))).speaker);
    }
    

    string portrait()
    {
        return (this.lines.isEmpty() ? "" : (jcast!(GDDialogueBox.Line)(this.lines.get(this.current))).portrait_jfield);
    }
    

    int lineIndex()
    {
        return this.current;
    }
    

    int lineCount()
    {
        return this.lines.size();
    }
    

    void advance(GDInstructionState state)
    {
        if (!this.open_jfield || this.lines.isEmpty()) {
            return;
        }
        if (this.typing()) {
            this.skip();
        } else if (this.waiting()) {
            this.picked_jfield = jstringOf(this.ids.get(this.focused_jfield));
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
    

    void input(GDInstructionState state, GDGameLayer layer)
    {
        long frame = state.frameIndex();
        if (!this.open_jfield || this.inputFrame == frame) {
            return;
        }
        this.inputFrame = frame;
        if (this.pendingClose) {
            this.close(state);
            return;
        }
        if (this.typing()) {
            int before = jdoubleToInt(this.revealed);
            this.revealed = Math.min(jlength((jcast!(GDDialogueBox.Line)(this.lines.get(this.current))).body_), this.revealed + this.speed * state.dialogueDelta);
            if (jdoubleToInt(this.revealed) > before) {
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
            if (cast(int) this.bounds.length != 2 + 4 * this.ids.size()) {
                this.choiceBounds(layer.getYP(), jnewArray!(int[])(0));
            }
            int hit = state.titleHit(layer, this.bounds);
            if (hit >= 0) {
                this.focused_jfield = hit;
                this.advance(state);
                return;
            }
            if (state.justPressed("Up") || state.justPressed("w")) {
                this.focused_jfield = jrem((this.focused_jfield + this.ids.size() - 1), this.ids.size());
            } else if (state.justPressed("Down") || state.justPressed("s")) {
                this.focused_jfield = jrem((this.focused_jfield + 1), this.ids.size());
            }
        } else if ((this.anywhere ? state.hasDialogueClick() : state.clicked(layer))) {
            this.advance(state);
            return;
        }
        if (state.justPressed("Space") || state.justPressed("Return")) {
            this.advance(state);
        }
    }
    

    private void choiceBounds(int originY, int[] measured)
    {
        int width = this.style[GDDialogueBox.WIDTH];
        int height = this.style[GDDialogueBox.HEIGHT];
        int margin = this.style[GDDialogueBox.SIDE_MARGIN];
        int h = this.style[GDDialogueBox.BUTTON_HEIGHT];
        int stack = this.ids.size() * (h + this.spacing) - this.spacing;
        int gap = this.style[GDDialogueBox.GAP];
        int top = (originY >= stack + gap + 8 ? -stack - gap : height + gap);
        int[] shape = jnewArray!(int[])(2 + 4 * this.ids.size());
        shape[0] = width;
        shape[1] = height;
        int widest = 0;
        foreach (int label; measured) {
            widest = Math.max(widest, label);
        }
        for (int i = 0; i < this.ids.size(); i++) {
            int w = this.style[GDDialogueBox.BUTTON_WIDTH];
            if (i < cast(int) measured.length && jstring_startsWith(this.widthMode, "Fit to")) {
                int text = (jstring_equals(this.widthMode, "Fit to each label") ? measured[i] : widest);
                w = Math.min(width - 2 * margin, Math.max(this.style[GDDialogueBox.MINIMUM_WIDTH], text + h));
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
        while (first < jlength(text)) {
            int end = first;
            int space = -1;
            while (end < jlength(text) && jstring_charAt(text, end) != cast(wchar) '\n') {
                if (end > first && font.stringWidth(jstring_substring(text, first, end + 1)) > width) {
                    break;
                }
                if (jstring_charAt(text, end) == cast(wchar) ' ') {
                    space = end;
                }
                end++;
            }
            if (end < jlength(text) && jstring_charAt(text, end) != cast(wchar) '\n' && space > first) {
                end = space;
            }
            this.starts.add(jboxAny(Integer.valueOf(first)));
            this.ends.add(jboxAny(Integer.valueOf(end)));
            first = end;
            while (first < jlength(text) && jstring_charAt(text, first) == cast(wchar) ' ') {
                first++;
            }
            if (first < jlength(text) && jstring_charAt(text, first) == cast(wchar) '\n') {
                first++;
            }
        }
    }
    

    void paint(Graphics graphics, int x, int y, int width, int height)
    {
        if (!this.open_jfield || this.lines.isEmpty() || width <= 0 || height <= 0) {
            return;
        }
        GDDialogueBox.Line line = jcast!(GDDialogueBox.Line)(this.lines.get(this.current));
        Font previous = graphics.getFont();
        int color = graphics.getColor();
        double sx = cast(double) (width) / cast(double) (this.style[GDDialogueBox.WIDTH]);
        double sy = cast(double) (height) / cast(double) (this.style[GDDialogueBox.HEIGHT]);
        bool hasPortrait = this.portrait_jfield && !line.portrait_jfield.isEmpty() && this.style[GDDialogueBox.FULL_LEFT] < this.style[GDDialogueBox.BODY_LEFT];
        int left = (hasPortrait ? this.style[GDDialogueBox.BODY_LEFT] : this.style[GDDialogueBox.FULL_LEFT]);
        int textWidth = Math.max(1, jdoubleToInt((cast(double) ((this.style[GDDialogueBox.BODY_WIDTH] + this.style[GDDialogueBox.BODY_LEFT] - left)) * sx)));
        int top = y + jdoubleToInt((cast(double) (this.style[GDDialogueBox.BODY_TOP]) * sy));
        int accent = (this.style[GDDialogueBox.WIDTH] > 800 ? 0x296451 : 0x246181);
        { bool jthrown0; void jfinally0() {
            graphics.setFont(previous);
            graphics.setColor(color);
        }
        try {
            Font normal = Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, height / 11));
            Font bold = Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(10, height / 11));
            if (this.layoutDirty) {
                this.layoutBodyText(line.body_, normal, textWidth);
                int[] widths = jnewArray!(int[])(this.labels.size());
                for (int i = 0; i < cast(int) widths.length; i++) {
                    widths[i] = jdoubleToInt(Math.ceil(cast(double) (bold.stringWidth(jstringOf(this.labels.get(i)))) / sx));
                }
                this.choiceBounds(jdoubleToInt((cast(double) (y) / sy)), widths);
                this.layoutDirty = false;
            }
            GDSettingsDialog.box(graphics, x, y + height / 8, width, height * 7 / 8, accent);
            GDSettingsDialog.box(graphics, x + 4, y + height / 8 + 4, width - 8, height * 7 / 8 - 8, 0x162338);
            graphics.setFont(bold);
            if (!jstring_isEmpty(line.speaker)) {
                int plate = Math.min(width * 4 / 5, Math.max(width / 4, bold.stringWidth(line.speaker) + 40));
                GDSettingsDialog.box(graphics, x + width / 16, y, plate, height / 4, accent);
                GDSettingsDialog.center(graphics, line.speaker, x + width / 16 + plate / 2, y + height / 8);
            }
            if (hasPortrait) {
                int inset = x + jdoubleToInt((cast(double) (this.style[GDDialogueBox.FULL_LEFT]) * sx));
                int size = jdoubleToInt((cast(double) ((left - this.style[GDDialogueBox.FULL_LEFT])) * sx)) - 14;
                GDSettingsDialog.box(graphics, inset, top, size, size, accent);
                GDSettingsDialog.center(graphics, line.portrait_jfield, inset + size / 2, top + size / 2);
            }
            graphics.setFont(normal);
            for (int i = 0; i < this.starts.size(); i++) {
                int start = (jcast!(Integer)(this.starts.get(i))).intValue();
                int end = Math.min((jcast!(Integer)(this.ends.get(i))).intValue(), jdoubleToInt(this.revealed));
                if (end <= start) {
                    continue;
                }
                GDSettingsDialog.text(graphics, jstring_substring(line.body_, start, end), x + jdoubleToInt((cast(double) (left) * sx)), top + i * normal.getHeight() + normal.getHeight() / 2, 0xffffff);
            }
            if (this.waiting()) {
                graphics.setFont(bold);
                for (int i = 0; i < this.ids.size(); i++) {
                    int start = 2 + 4 * i;
                    int bx = x + jdoubleToInt((cast(double) (this.bounds[start]) * sx));
                    int by = y + jdoubleToInt((cast(double) (this.bounds[start + 1]) * sy));
                    int w = jdoubleToInt((cast(double) (this.bounds[start + 2]) * sx));
                    int h = jdoubleToInt((cast(double) (this.bounds[start + 3]) * sy));
                    GDSettingsDialog.box(graphics, bx, by, w, h, (i == this.focused_jfield ? 0x8c5b26 : accent));
                    GDSettingsDialog.center(graphics, jstringOf(this.labels.get(i)), bx + w / 2, by + h / 2);
                }
            } else if (!this.typing()) {
                GDSettingsDialog.text(graphics, ">", x + width - 46, y + height - 34, 0xffdc84);
            }
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
    }

    static final class Line : JObjectBase
    {
        private string speaker; alias speaker_jfield = speaker;
        private string body_; alias body__jfield = body_;
        private string portrait; alias portrait_jfield = portrait;
        

        this(string speaker, string body_, string portrait)
        {
            this.speaker = speaker;
            this.body_ = body_;
            this.portrait_jfield = portrait;
        }
    }
}

