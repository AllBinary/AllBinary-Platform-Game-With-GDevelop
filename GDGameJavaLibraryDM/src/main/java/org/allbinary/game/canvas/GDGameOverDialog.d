// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDGameOverDialog;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_canvas_GDInstructionState;
static import org_allbinary_game_canvas_GDSettingsDialog;

//Score and retry controls for the GameOverDialog extension.
final class GDGameOverDialog : JObjectBase
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    alias GDSettingsDialog = org_allbinary_game_canvas_GDSettingsDialog.GDSettingsDialog;
    private string header; alias header_jfield = header;
    private string highScore; alias highScore_jfield = highScore;
    private string retry; alias retry_jfield = retry;
    private int maximum; alias maximum_jfield = maximum;
    private int[] bounds; alias bounds_jfield = bounds;
    private bool ready; alias ready_jfield = ready;
    private string scoreLabel = ""; alias scoreLabel_jfield = scoreLabel;
    private string challenge = ""; alias challenge_jfield = challenge;
    private static __gshared GDGameOverDialog jcell_EMPTY;
    static ref GDGameOverDialog EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDGameOverDialog("", "", "", 0, jnewArray!(int[])(0));
}
    

    this(string header, string highScore, string retry, int maximum, int[] bounds)
    {
        this.header = header;
        this.highScore = highScore;
        this.retry = retry;
        this.maximum = maximum;
        this.bounds = bounds;
    }
    

    void reset()
    {
        this.ready = false;
    }
    

    void setScore(int score)
    {
        this.scoreLabel = "You got " ~ jstr(score) ~ " points!";
        this.challenge = (score < this.maximum ? "Can you get " ~ jstr(this.maximum) ~ " points?" : this.highScore);
        this.ready = true;
    }
    

    bool retryClicked(GDInstructionState state, GDGameLayer layer)
    {
        return this.ready && layer.isVisible() && state.titleHit(layer, this.bounds) == 0;
    }
    

    void paint(Graphics graphics, int x, int y, int width, int height)
    {
        if (!this.ready || width <= 0 || height <= 0 || this.bounds[0] <= 0 || this.bounds[1] <= 0) {
            return;
        }
        Font font = graphics.getFont();
        int color = graphics.getColor();
        { bool jthrown0; void jfinally0() {
            graphics.setFont(font);
            graphics.setColor(color);
        }
        try {
            int center = x + width / 2;
            GDSettingsDialog.box(graphics, x, y, width, height, 0x20213b);
            graphics.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, height / 11)));
            GDSettingsDialog.center(graphics, this.header, center, y + height / 4);
            graphics.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, height / 16)));
            GDSettingsDialog.center(graphics, this.scoreLabel, center, y + height * 2 / 5);
            GDSettingsDialog.center(graphics, this.challenge, center, y + height * 3 / 5);
            int left = x + jdiv(this.bounds[2] * width, this.bounds[0]);
            int top = y + jdiv(this.bounds[3] * height, this.bounds[1]);
            int w = jdiv(this.bounds[4] * width, this.bounds[0]);
            int h = jdiv(this.bounds[5] * height, this.bounds[1]);
            GDSettingsDialog.box(graphics, left, top, w, h, 0x783ac2);
            GDSettingsDialog.center(graphics, this.retry, left + w / 2, top + h / 2);
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
    }
}

