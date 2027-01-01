// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Local queued dialogue and choices. The event sheet owns the results of each choice. 
class GDDialogueBox : JObjectBase
{
    ArrayList@ lines_GDDialogueBox;
    ArrayList@ ids_GDDialogueBox;
    ArrayList@ labels_GDDialogueBox;
    ArrayList@ starts_GDDialogueBox;
    ArrayList@ ends_GDDialogueBox;
    double initialSpeed_GDDialogueBox;
    bool openOnAdd_GDDialogueBox;
    bool anywhere_GDDialogueBox;
    bool initialPause_GDDialogueBox;
    bool escape_GDDialogueBox;
    bool initialPortrait_GDDialogueBox;
    bool closeAtEnd_GDDialogueBox;
    bool controls_GDDialogueBox;
    string widthMode_GDDialogueBox;
    int spacing_GDDialogueBox;
    int[]@ style_GDDialogueBox;
    int[]@ bounds_GDDialogueBox;
    int current_GDDialogueBox;
    int focused_GDDialogueBox;
    double speed_GDDialogueBox;
    double revealed_GDDialogueBox;
    double priorScale_GDDialogueBox;
    bool open_GDDialogueBox;
    bool pause_GDDialogueBox;
    bool portrait_Line;
    bool pendingClose_GDDialogueBox;
    bool layoutDirty_GDDialogueBox;
    string picked_GDDialogueBox;
    int64 inputFrame_GDDialogueBox;
    int64 openedFrame_GDDialogueBox;
    int64 pickedFrame_GDDialogueBox;
    int64 advancedFrame_GDDialogueBox;
    int64 typedFrame_GDDialogueBox;
    int64 finishedFrame_GDDialogueBox;

    // Java field initializers run after the super constructor
    void jfields_GDDialogueBox()
    {
    @this.lines_GDDialogueBox = ArrayList().jinit_ArrayList();
    @this.ids_GDDialogueBox = ArrayList().jinit_ArrayList();
    @this.labels_GDDialogueBox = ArrayList().jinit_ArrayList();
    @this.starts_GDDialogueBox = ArrayList().jinit_ArrayList();
    @this.ends_GDDialogueBox = ArrayList().jinit_ArrayList();
    
    
    
    
    
    
    
    
    
    
    
    @this.bounds_GDDialogueBox = array<int>(0);
    
    
    
    
    this.priorScale_GDDialogueBox = 1.0;
    
    
    
    
    
    this.picked_GDDialogueBox = "";
    this.inputFrame_GDDialogueBox = int64(-1);
    this.openedFrame_GDDialogueBox = int64(-1);
    this.pickedFrame_GDDialogueBox = int64(-1);
    this.advancedFrame_GDDialogueBox = int64(-1);
    this.typedFrame_GDDialogueBox = int64(-1);
    this.finishedFrame_GDDialogueBox = int64(-1);
    }
    

    GDDialogueBox@ jinit_GDDialogueBox(double speed, bool openOnAdd, bool anywhere, bool pause, bool escape, bool portrait, bool closeAtEnd, bool controls, string widthMode, int spacing, int[]@ style)
    {
        this.jfields_GDDialogueBox();
        this.initialSpeed_GDDialogueBox = speed;
        this.openOnAdd_GDDialogueBox = openOnAdd;
        this.anywhere_GDDialogueBox = anywhere;
        this.initialPause_GDDialogueBox = pause;
        this.escape_GDDialogueBox = escape;
        this.initialPortrait_GDDialogueBox = portrait;
        this.closeAtEnd_GDDialogueBox = closeAtEnd;
        this.controls_GDDialogueBox = controls;
        this.widthMode_GDDialogueBox = widthMode;
        this.spacing_GDDialogueBox = spacing;
        @this.style_GDDialogueBox = style;
        this.reset();
        return this;
    }
    

    void reset()
    {
        this.clear();
        this.open_GDDialogueBox = false;
        this.pause_GDDialogueBox = this.initialPause_GDDialogueBox;
        this.portrait_Line = this.initialPortrait_GDDialogueBox;
        this.speed_GDDialogueBox = this.initialSpeed_GDDialogueBox;
        this.inputFrame_GDDialogueBox = int64(-1);
        this.openedFrame_GDDialogueBox = int64(-1);
        this.pickedFrame_GDDialogueBox = int64(-1);
        this.finishedFrame_GDDialogueBox = int64(-1);
        this.advancedFrame_GDDialogueBox = int64(-1);
        this.typedFrame_GDDialogueBox = int64(-1);
        this.picked_GDDialogueBox = "";
    }
    

    void clear()
    {
        this.lines_GDDialogueBox.clear();
        this.ids_GDDialogueBox.clear();
        this.labels_GDDialogueBox.clear();
        this.current_GDDialogueBox = 0;
        this.focused_GDDialogueBox = 0;
        this.revealed_GDDialogueBox = 0.0;
        this.layoutDirty_GDDialogueBox = true;
        @this.bounds_GDDialogueBox = array<int>(0);
    }
    

    void setPause(GDInstructionState@ state, bool pause)
    {
        if (this.open_GDDialogueBox && this.pause_GDDialogueBox != pause) {
            if (pause) {
                this.priorScale_GDDialogueBox = state.timeScale;
                state.timeScale = 0.0;
            } else {
                state.timeScale = this.priorScale_GDDialogueBox;
            }
        }
        this.pause_GDDialogueBox = pause;
    }
    

    void setPortrait(bool portrait)
    {
        this.portrait_Line = portrait;
        this.layoutDirty_GDDialogueBox = true;
    }
    

    void setSpeed(double speed)
    {
        this.speed_GDDialogueBox = speed;
        if (speed <= 0.0) {
            this.skip();
        }
    }
    

    void open(GDInstructionState@ state)
    {
        if (!this.open_GDDialogueBox && this.pause_GDDialogueBox) {
            this.priorScale_GDDialogueBox = state.timeScale;
            state.timeScale = 0.0;
        }
        this.open_GDDialogueBox = true;
        this.openedFrame_GDDialogueBox = state.frameIndex();
        this.inputFrame_GDDialogueBox = this.openedFrame_GDDialogueBox;
        this.pendingClose_GDDialogueBox = false;
        this.current_GDDialogueBox = 0;
        this.loadLine();
    }
    

    void close(GDInstructionState@ state)
    {
        if (this.open_GDDialogueBox && this.pause_GDDialogueBox) {
            state.timeScale = this.priorScale_GDDialogueBox;
        }
        this.open_GDDialogueBox = false;
        this.pendingClose_GDDialogueBox = false;
    }
    

    void addLine(GDInstructionState@ state, string speaker, string body, string portrait, bool replace)
    {
        if (replace) {
            this.clear();
        }
        this.lines_GDDialogueBox.add(GDDialogueBox_Line().jinit_GDDialogueBox_Line(speaker, body, portrait));
        this.pendingClose_GDDialogueBox = false;
        if (!this.open_GDDialogueBox && (this.openOnAdd_GDDialogueBox || replace)) {
            this.open(state);
        } else if (this.lines_GDDialogueBox.size() == 1) {
            this.loadLine();
        }
    }
    

    void addChoice(string id, string label)
    {
        this.ids_GDDialogueBox.add(jbox(id));
        this.labels_GDDialogueBox.add(jbox(label));
        this.layoutDirty_GDDialogueBox = true;
    }
    

    void loadLine()
    {
        this.focused_GDDialogueBox = 0;
        this.revealed_GDDialogueBox = 0.0;
        this.layoutDirty_GDDialogueBox = true;
        if (this.speed_GDDialogueBox <= 0.0) {
            this.skip();
        }
    }
    

    void skip()
    {
        if (this.current_GDDialogueBox < this.lines_GDDialogueBox.size()) {
            this.revealed_GDDialogueBox = double(int((cast<GDDialogueBox_Line>(this.lines_GDDialogueBox.get(this.current_GDDialogueBox))).body_Line.length()));
        }
    }
    

    bool typing()
    {
        return this.open_GDDialogueBox && this.current_GDDialogueBox < this.lines_GDDialogueBox.size() && this.revealed_GDDialogueBox < double(int((cast<GDDialogueBox_Line>(this.lines_GDDialogueBox.get(this.current_GDDialogueBox))).body_Line.length()));
    }
    

    bool waiting()
    {
        return this.open_GDDialogueBox && !this.typing() && this.current_GDDialogueBox + 1 == this.lines_GDDialogueBox.size() && !this.ids_GDDialogueBox.isEmpty();
    }
    

    bool isOpen()
    {
        return this.open_GDDialogueBox;
    }
    

    bool finished(int64 frame)
    {
        return this.finishedFrame_GDDialogueBox == frame;
    }
    

    bool advanced(int64 frame)
    {
        return this.advancedFrame_GDDialogueBox == frame;
    }
    

    bool typed(int64 frame)
    {
        return this.typedFrame_GDDialogueBox == frame;
    }
    

    bool chose(int64 frame)
    {
        return this.pickedFrame_GDDialogueBox == frame;
    }
    

    string picked(int64 frame)
    {
        return (this.chose(frame) ? this.picked_GDDialogueBox : "");
    }
    

    string focusedChoice()
    {
        return (this.waiting() ? (jstringOf(this.ids_GDDialogueBox.get(this.focused_GDDialogueBox))) : "");
    }
    

    string speaker()
    {
        return (this.lines_GDDialogueBox.isEmpty() ? "" : (cast<GDDialogueBox_Line>(this.lines_GDDialogueBox.get(this.current_GDDialogueBox))).speaker_Line);
    }
    

    string portrait()
    {
        return (this.lines_GDDialogueBox.isEmpty() ? "" : (cast<GDDialogueBox_Line>(this.lines_GDDialogueBox.get(this.current_GDDialogueBox))).portrait_Line);
    }
    

    int lineIndex()
    {
        return this.current_GDDialogueBox;
    }
    

    int lineCount()
    {
        return this.lines_GDDialogueBox.size();
    }
    

    void advance(GDInstructionState@ state)
    {
        if (!this.open_GDDialogueBox || this.lines_GDDialogueBox.isEmpty()) {
            return;
        }
        if (this.typing()) {
            this.skip();
        } else if (this.waiting()) {
            this.picked_GDDialogueBox = jstringOf(this.ids_GDDialogueBox.get(this.focused_GDDialogueBox));
            this.pickedFrame_GDDialogueBox = state.frameIndex();
            this.clear();
            this.pendingClose_GDDialogueBox = this.closeAtEnd_GDDialogueBox;
        } else if (this.current_GDDialogueBox + 1 < this.lines_GDDialogueBox.size()) {
            this.current_GDDialogueBox++;
            this.advancedFrame_GDDialogueBox = state.frameIndex();
            this.loadLine();
        } else {
            this.finishedFrame_GDDialogueBox = state.frameIndex();
            this.clear();
            if (this.closeAtEnd_GDDialogueBox) {
                this.close(state);
            }
        }
    }
    

    void input(GDInstructionState@ state, GDGameLayer@ layer)
    {
        int64 frame = state.frameIndex();
        if (!this.open_GDDialogueBox || this.inputFrame_GDDialogueBox == frame) {
            return;
        }
        this.inputFrame_GDDialogueBox = frame;
        if (this.pendingClose_GDDialogueBox) {
            this.close(state);
            return;
        }
        if (this.typing()) {
            int before = int(jdoubleToInt(this.revealed_GDDialogueBox));
            this.revealed_GDDialogueBox = Math::min(int((cast<GDDialogueBox_Line>(this.lines_GDDialogueBox.get(this.current_GDDialogueBox))).body_Line.length()), this.revealed_GDDialogueBox + this.speed_GDDialogueBox * state.dialogueDelta);
            if (int(jdoubleToInt(this.revealed_GDDialogueBox)) > before) {
                this.typedFrame_GDDialogueBox = frame;
            }
        }
        if (!this.controls_GDDialogueBox || !layer.isVisible() || !state.layerVisible(layer.gdObject.gdLayerName) || frame - this.openedFrame_GDDialogueBox < 2) {
            return;
        }
        if (this.escape_GDDialogueBox && state.justPressed("Escape")) {
            this.close(state);
            return;
        }
        if (this.waiting()) {
            if (int(this.bounds_GDDialogueBox.length()) != 2 + 4 * this.ids_GDDialogueBox.size()) {
                this.choiceBounds(layer.getYP(), array<int>(0));
            }
            int hit = state.titleHit(layer, this.bounds_GDDialogueBox);
            if (hit >= 0) {
                this.focused_GDDialogueBox = hit;
                this.advance(state);
                return;
            }
            if (state.justPressed("Up") || state.justPressed("w")) {
                this.focused_GDDialogueBox = jrem(this.ids_GDDialogueBox.size(), (this.focused_GDDialogueBox + this.ids_GDDialogueBox.size() - 1));
            } else if (state.justPressed("Down") || state.justPressed("s")) {
                this.focused_GDDialogueBox = jrem(this.ids_GDDialogueBox.size(), (this.focused_GDDialogueBox + 1));
            }
        } else if ((this.anywhere_GDDialogueBox ? state.hasDialogueClick() : state.clicked(layer))) {
            this.advance(state);
            return;
        }
        if (state.justPressed("Space") || state.justPressed("Return")) {
            this.advance(state);
        }
    }
    

    void choiceBounds(int originY, int[]@ measured)
    {
        int width = this.style_GDDialogueBox[GDDialogueBox::WIDTH];
        int height = this.style_GDDialogueBox[GDDialogueBox::HEIGHT];
        int margin = this.style_GDDialogueBox[GDDialogueBox::SIDE_MARGIN];
        int h = this.style_GDDialogueBox[GDDialogueBox::BUTTON_HEIGHT];
        int stack = this.ids_GDDialogueBox.size() * (h + this.spacing_GDDialogueBox) - this.spacing_GDDialogueBox;
        int gap = this.style_GDDialogueBox[GDDialogueBox::GAP];
        int top = (originY >= stack + gap + 8 ? -stack - gap : height + gap);
        int[]@ shape = array<int>(2 + 4 * this.ids_GDDialogueBox.size());
        shape[0] = width;
        shape[1] = height;
        int widest = 0;
        { auto@ jeach0 = measured; for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
            int label = jeach0[jindex0];
            widest = Math::max(widest, label);
        } }
        for (int i = 0; i < this.ids_GDDialogueBox.size(); i++) {
            int w = this.style_GDDialogueBox[GDDialogueBox::BUTTON_WIDTH];
            if (i < int(measured.length()) && String::startsWith(this.widthMode_GDDialogueBox, "Fit to")) {
                int text = ((this.widthMode_GDDialogueBox == "Fit to each label") ? measured[i] : widest);
                w = Math::min(width - 2 * margin, Math::max(this.style_GDDialogueBox[GDDialogueBox::MINIMUM_WIDTH], text + h));
            }
            int start = 2 + i * 4;
            shape[start] = width - margin - w;
            shape[start + 1] = top + i * (h + this.spacing_GDDialogueBox);
            shape[start + 2] = w;
            shape[start + 3] = h;
        }
        @this.bounds_GDDialogueBox = shape;
    }
    

    void layoutBodyText(string text, Font@ font, int width)
    {
        this.starts_GDDialogueBox.clear();
        this.ends_GDDialogueBox.clear();
        int first = 0;
        while (first < int(text.length())) {
            int end = first;
            int space = -1;
            while (end < int(text.length()) && String::charAt(text, end) != uint16('\n')) {
                if (end > first && font.stringWidth(String::substring(text, first, end + 1)) > width) {
                    break;
                }
                if (String::charAt(text, end) == uint16(' ')) {
                    space = end;
                }
                end++;
            }
            if (end < int(text.length()) && String::charAt(text, end) != uint16('\n') && space > first) {
                end = space;
            }
            this.starts_GDDialogueBox.add(Integer::valueOf(first));
            this.ends_GDDialogueBox.add(Integer::valueOf(end));
            first = end;
            while (first < int(text.length()) && String::charAt(text, first) == uint16(' ')) {
                first++;
            }
            if (first < int(text.length()) && String::charAt(text, first) == uint16('\n')) {
                first++;
            }
        }
    }
    

    void paint(Graphics@ graphics, int x, int y, int width, int height)
    {
        if (!this.open_GDDialogueBox || this.lines_GDDialogueBox.isEmpty() || width <= 0 || height <= 0) {
            return;
        }
        GDDialogueBox_Line@ line = cast<GDDialogueBox_Line>(this.lines_GDDialogueBox.get(this.current_GDDialogueBox));
        Font@ previous = graphics.getFont();
        int color = graphics.getColor();
        double sx = jdiv(double(this.style_GDDialogueBox[GDDialogueBox::WIDTH]), double(width));
        double sy = jdiv(double(this.style_GDDialogueBox[GDDialogueBox::HEIGHT]), double(height));
        bool hasPortrait = this.portrait_Line && !line.portrait_Line.isEmpty() && this.style_GDDialogueBox[GDDialogueBox::FULL_LEFT] < this.style_GDDialogueBox[GDDialogueBox::BODY_LEFT];
        int left = (hasPortrait ? this.style_GDDialogueBox[GDDialogueBox::BODY_LEFT] : this.style_GDDialogueBox[GDDialogueBox::FULL_LEFT]);
        int textWidth = Math::max(1, int(jdoubleToInt((double((this.style_GDDialogueBox[GDDialogueBox::BODY_WIDTH] + this.style_GDDialogueBox[GDDialogueBox::BODY_LEFT] - left)) * sx))));
        int top = y + int(jdoubleToInt((double(this.style_GDDialogueBox[GDDialogueBox::BODY_TOP]) * sy)));
        int accent = (this.style_GDDialogueBox[GDDialogueBox::WIDTH] > 800 ? int(0x296451) : int(0x246181));
        {
            Throwable@ jfinally0;
            try {
            Font@ normal = Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_PLAIN, Math::max(10, height / 11));
            Font@ bold = Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_BOLD, Math::max(10, height / 11));
            if (this.layoutDirty_GDDialogueBox) {
                this.layoutBodyText(line.body_Line, normal, textWidth);
                int[]@ widths = array<int>(this.labels_GDDialogueBox.size());
                for (int i = 0; i < int(widths.length()); i++) {
                    widths[i] = int(jdoubleToInt(Math::ceil((sx == 0 ? jdiv(sx, double(bold.stringWidth(jstringOf(this.labels_GDDialogueBox.get(i))))) : double(bold.stringWidth(jstringOf(this.labels_GDDialogueBox.get(i)))) / sx))));
                }
                this.choiceBounds(int(jdoubleToInt(((sy == 0 ? jdiv(sy, double(y)) : double(y) / sy)))), widths);
                this.layoutDirty_GDDialogueBox = false;
            }
            GDSettingsDialog::box(graphics, x, y + height / 8, width, height * 7 / 8, accent);
            GDSettingsDialog::box(graphics, x + 4, y + height / 8 + 4, width - 8, height * 7 / 8 - 8, int(0x162338));
            graphics.setFont(bold);
            if (!line.speaker_Line.isEmpty()) {
                int plate = Math::min(width * 4 / 5, Math::max(width / 4, bold.stringWidth(line.speaker_Line) + 40));
                GDSettingsDialog::box(graphics, x + width / 16, y, plate, height / 4, accent);
                GDSettingsDialog::center(graphics, line.speaker_Line, x + width / 16 + plate / 2, y + height / 8);
            }
            if (hasPortrait) {
                int inset = x + int(jdoubleToInt((double(this.style_GDDialogueBox[GDDialogueBox::FULL_LEFT]) * sx)));
                int size = int(jdoubleToInt((double((left - this.style_GDDialogueBox[GDDialogueBox::FULL_LEFT])) * sx))) - 14;
                GDSettingsDialog::box(graphics, inset, top, size, size, accent);
                GDSettingsDialog::center(graphics, line.portrait_Line, inset + size / 2, top + size / 2);
            }
            graphics.setFont(normal);
            for (int i = 0; i < this.starts_GDDialogueBox.size(); i++) {
                int start = (cast<JInteger>(this.starts_GDDialogueBox.get(i))).intValue();
                int end = Math::min((cast<JInteger>(this.ends_GDDialogueBox.get(i))).intValue(), int(jdoubleToInt(this.revealed_GDDialogueBox)));
                if (end <= start) {
                    continue;
                }
                auto jo1 = String::substring(line.body_Line, start, end); GDSettingsDialog::text(graphics, jo1, x + int(jdoubleToInt((double(left) * sx))), top + i * normal.getHeight() + normal.getHeight() / 2, int(0xffffff));
            }
            if (this.waiting()) {
                graphics.setFont(bold);
                for (int i = 0; i < this.ids_GDDialogueBox.size(); i++) {
                    int start = 2 + 4 * i;
                    int bx = x + int(jdoubleToInt((double(this.bounds_GDDialogueBox[start]) * sx)));
                    int by = y + int(jdoubleToInt((double(this.bounds_GDDialogueBox[start + 1]) * sy)));
                    int w = int(jdoubleToInt((double(this.bounds_GDDialogueBox[start + 2]) * sx)));
                    int h = int(jdoubleToInt((double(this.bounds_GDDialogueBox[start + 3]) * sy)));
                    GDSettingsDialog::box(graphics, bx, by, w, h, (i == this.focused_GDDialogueBox ? int(0x8c5b26) : accent));
                    GDSettingsDialog::center(graphics, jstringOf(this.labels_GDDialogueBox.get(i)), bx + w / 2, by + h / 2);
                }
            } else if (!this.typing()) {
                GDSettingsDialog::text(graphics, ">", x + width - 46, y + height - 34, int(0xffdc84));
            }
            } catch {
                @jfinally0 = jcatch();
            }
            graphics.setFont(previous);
            graphics.setColor(color);
            if (jfinally0 !is null) { jthrow(jfinally0); }
        }
    }
}

namespace GDDialogueBox
{
    const int WIDTH = 0;
    const int HEIGHT = 1;
    const int BODY_LEFT = 2;
    const int BODY_TOP = 3;
    const int BODY_WIDTH = 4;
    const int FULL_LEFT = 5;
    const int BUTTON_WIDTH = 6;
    const int BUTTON_HEIGHT = 7;
    const int SIDE_MARGIN = 8;
    const int MINIMUM_WIDTH = 9;
    const int GAP = 10;

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDDialogueBox().jinit_GDDialogueBox(0, false, false, false, false, false, false, false, "", 0, array<int>(0));
        
        
        
        
        
        
        
        
        
        
        
    }

    GDDialogueBox@ jcell_EMPTY;
    GDDialogueBox@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDDialogueBox@ value) property { jclinit(); @jcell_EMPTY = value; }
}

class GDDialogueBox_Line : JObjectBase
{
    string speaker_Line;
    string body_Line;
    string portrait_Line;
        

        GDDialogueBox_Line@ jinit_GDDialogueBox_Line(string speaker, string body, string portrait)
        {
            this.speaker_Line = speaker;
            this.body_Line = body;
            this.portrait_Line = portrait;
            return this;
        }
}

