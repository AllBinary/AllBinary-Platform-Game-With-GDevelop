// Generated Code Do Not Modify

using System;
using System.Linq;
using Font = javax.microedition.lcdui.Font;
using Graphics = javax.microedition.lcdui.Graphics;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;

namespace org.allbinary.game.canvas;

// Score and retry controls for the GameOverDialog extension. 
public class GDGameOverDialog
{
    public static readonly GDGameOverDialog EMPTY = new GDGameOverDialog("", "", "", 0, new int[0]);
    private readonly string header;
    private readonly string highScore;
    private readonly string retry;
    private readonly int maximum;
    private readonly int[] bounds;
    private bool ready = false;
    private string scoreLabel = "";
    private string challenge = "";
    public GDGameOverDialog(string header, string highScore, string retry, int maximum, int[] bounds)
    {
        this.header = header;
        this.highScore = highScore;
        this.retry = retry;
        this.maximum = maximum;
        this.bounds = bounds;
    }

    public virtual void reset()
    {
        this.ready = false;
    }

    public virtual void setScore(int score)
    {
        this.scoreLabel = "You got " + score + " points!";
        this.challenge = (score < this.maximum ? "Can you get " + this.maximum + " points?" : this.highScore);
        this.ready = true;
    }

    public virtual bool retryClicked(GDInstructionState state, GDGameLayer layer)
    {
        return this.ready && layer.isVisible() && state.titleHit(layer, this.bounds) == 0;
    }

    public virtual void paint(Graphics graphics, int x, int y, int width, int height)
    {
        if (!this.ready || width <= 0 || height <= 0 || this.bounds[0] <= 0 || this.bounds[1] <= 0) {
            return;
        }
        Font font = graphics.getFont();
        int color = graphics.getColor();
        try {
            int center = x + width / 2;
            GDSettingsDialog.box(graphics, x, y, width, height, 0x20213b);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.Max(12, height / 11)));
            GDSettingsDialog.center(graphics, this.header, center, y + height / 4);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.Max(10, height / 16)));
            GDSettingsDialog.center(graphics, this.scoreLabel, center, y + height * 2 / 5);
            GDSettingsDialog.center(graphics, this.challenge, center, y + height * 3 / 5);
            int left = x + JavaOps.div(this.bounds[2] * width, this.bounds[0]);
            int top = y + JavaOps.div(this.bounds[3] * height, this.bounds[1]);
            int w = JavaOps.div(this.bounds[4] * width, this.bounds[0]);
            int h = JavaOps.div(this.bounds[5] * height, this.bounds[1]);
            GDSettingsDialog.box(graphics, left, top, w, h, 0x783ac2);
            GDSettingsDialog.center(graphics, this.retry, left + w / 2, top + h / 2);
        } finally {
            graphics.setFont(font);
            graphics.setColor(color);
        }
    }

}

