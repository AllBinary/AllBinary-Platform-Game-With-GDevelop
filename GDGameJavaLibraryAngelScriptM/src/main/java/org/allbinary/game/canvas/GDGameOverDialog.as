// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Score and retry controls for the GameOverDialog extension. 
class GDGameOverDialog : JObjectBase
{
    string header_GDGameOverDialog;
    string highScore_GDGameOverDialog;
    string retry_GDGameOverDialog;
    int maximum_GDGameOverDialog;
    int[]@ bounds_GDGameOverDialog;
    bool ready_GDGameOverDialog;
    string scoreLabel_GDGameOverDialog;
    string challenge_GDGameOverDialog;

    // Java field initializers run after the super constructor
    void jfields_GDGameOverDialog()
    {
    
    
    
    
    
    
    this.scoreLabel_GDGameOverDialog = "";
    this.challenge_GDGameOverDialog = "";
    }
    

    GDGameOverDialog@ jinit_GDGameOverDialog(string header, string highScore, string retry, int maximum, int[]@ bounds)
    {
        this.jfields_GDGameOverDialog();
        this.header_GDGameOverDialog = header;
        this.highScore_GDGameOverDialog = highScore;
        this.retry_GDGameOverDialog = retry;
        this.maximum_GDGameOverDialog = maximum;
        @this.bounds_GDGameOverDialog = bounds;
        return this;
    }
    

    void reset()
    {
        this.ready_GDGameOverDialog = false;
    }
    

    void setScore(int score)
    {
        this.scoreLabel_GDGameOverDialog = "You got " + jstr(score) + " points!";
        this.challenge_GDGameOverDialog = (score < this.maximum_GDGameOverDialog ? "Can you get " + jstr(this.maximum_GDGameOverDialog) + " points?" : this.highScore_GDGameOverDialog);
        this.ready_GDGameOverDialog = true;
    }
    

    bool retryClicked(GDInstructionState@ state, GDGameLayer@ layer)
    {
        return this.ready_GDGameOverDialog && layer.isVisible() && state.titleHit(layer, this.bounds_GDGameOverDialog) == 0;
    }
    

    void paint(Graphics@ graphics, int x, int y, int width, int height)
    {
        if (!this.ready_GDGameOverDialog || width <= 0 || height <= 0 || this.bounds_GDGameOverDialog[0] <= 0 || this.bounds_GDGameOverDialog[1] <= 0) {
            return;
        }
        Font@ font = graphics.getFont();
        int color = graphics.getColor();
        {
            Throwable@ jfinally0;
            try {
            int center = x + width / 2;
            GDSettingsDialog::box(graphics, x, y, width, height, int(0x20213b));
            graphics.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_BOLD, Math::max(12, height / 11)));
            GDSettingsDialog::center(graphics, this.header_GDGameOverDialog, center, y + height / 4);
            graphics.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_PLAIN, Math::max(10, height / 16)));
            GDSettingsDialog::center(graphics, this.scoreLabel_GDGameOverDialog, center, y + height * 2 / 5);
            GDSettingsDialog::center(graphics, this.challenge_GDGameOverDialog, center, y + height * 3 / 5);
            int left = x + jdiv(this.bounds_GDGameOverDialog[0], this.bounds_GDGameOverDialog[2] * width);
            int top = y + jdiv(this.bounds_GDGameOverDialog[1], this.bounds_GDGameOverDialog[3] * height);
            int w = jdiv(this.bounds_GDGameOverDialog[0], this.bounds_GDGameOverDialog[4] * width);
            int h = jdiv(this.bounds_GDGameOverDialog[1], this.bounds_GDGameOverDialog[5] * height);
            GDSettingsDialog::box(graphics, left, top, w, h, int(0x783ac2));
            GDSettingsDialog::center(graphics, this.retry_GDGameOverDialog, left + w / 2, top + h / 2);
            } catch {
                @jfinally0 = jcatch();
            }
            graphics.setFont(font);
            graphics.setColor(color);
            if (jfinally0 !is null) { jthrow(jfinally0); }
        }
    }
}

namespace GDGameOverDialog
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDGameOverDialog().jinit_GDGameOverDialog("", "", "", 0, array<int>(0));
    }

    GDGameOverDialog@ jcell_EMPTY;
    GDGameOverDialog@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDGameOverDialog@ value) property { jclinit(); @jcell_EMPTY = value; }
}

