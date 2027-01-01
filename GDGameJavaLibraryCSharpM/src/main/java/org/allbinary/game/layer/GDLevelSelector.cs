// Generated Code Do Not Modify

using System;
using System.Linq;
using Graphics = javax.microedition.lcdui.Graphics;
using Image = javax.microedition.lcdui.Image;

namespace org.allbinary.game.layer;

// Grid and map buttons use the authored tile order, including snake layouts. 
public class GDLevelSelector
{
    public static readonly GDLevelSelector NONE = new GDLevelSelector();
    private readonly int[] positions;
    private readonly int total;
    private readonly int slots;
    private readonly Image[] atlas;
    private readonly bool showStars;
    private object[] stars = new object[0];
    public int unlocked;
    public int chosen = 0;
    public int page = 0;
    private GDLevelSelector()
    {
        this.positions = new int[0];
        this.total = 0;
        this.slots = 0;
        this.atlas = new Image[0];
        this.showStars = false;
    }

    public GDLevelSelector(string resource, int count, int available, bool showStars, int[] positions)
    {
        this.positions = positions;
        this.total = count;
        this.unlocked = available;
        this.slots = positions.Length / 2 - 3;
        this.showStars = showStars;
        this.atlas = new Image[] { GDWorldImage.load(resource) };
    }

    public virtual void setStars(object[] values)
    {
        this.stars = values;
    }

    public virtual void goToLevel(int level)
    {
        if (this.slots > 0) {
            this.page = JavaOps.div(Math.Max(0, Math.Min(level, this.total) - 1), this.slots);
        }
    }

    public virtual void click(int x, int y)
    {
        for (int i = 0; i < this.slots + 2; i++) {
            int dx = x - this.positions[i * 2];
            int dy = y - this.positions[i * 2 + 1];
            int size = (i < this.slots ? 96 : 64);
            if (dx < 0 || dy < 0 || dx >= size || dy >= size) {
                continue;
            }
            if (i == this.slots) {
                this.page = Math.Max(0, this.page - 1);
            } else if (i > this.slots) {
                if ((this.page + 1) * this.slots < this.total) {
                    this.page++;
                }
            } else {
                int level = this.page * this.slots + i + 1;
                if (level <= this.unlocked && level <= this.total) {
                    this.chosen = level;
                }
            }
            return;
        }
    }

    private void region(Graphics graphics, int index, int width, int height, int x, int y)
    {
        graphics.drawRegion(this.atlas[0], index % 10 * 96, index / 10 * 96, width, height, 0, x, y, Graphics.TOP | Graphics.LEFT);
    }

    public virtual void paint(Graphics graphics, int x, int y)
    {
        for (int i_swtLocal0 = 0; i_swtLocal0 < this.slots; i_swtLocal0++) {
            int level = this.page * this.slots + i_swtLocal0 + 1;
            if (level > this.total) {
                break;
            }
            int left = x + this.positions[2 * i_swtLocal0];
            int top = y + this.positions[2 * i_swtLocal0 + 1];
            this.region(graphics, (level <= this.unlocked ? level : 0), 96, 96, left, top);
            if (this.showStars) {
                int score = (level <= this.stars.Length && this.stars[level - 1] is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal ? global::java.lang.JavaNumber.intValue((((object) this.stars[level - 1]))) : 0);
                this.region(graphics, this.total + 1 + Math.Max(0, Math.Min(3, score)), 91, 35, left + 2, top + 98);
            }
        }
        if (this.total > this.slots) {
            this.region(graphics, this.total + 7 + this.page, 96, 40, x + this.positions[this.positions.Length - 2], y + this.positions[this.positions.Length - 1]);
            for (int i_swtLocal1 = 0; i_swtLocal1 < 2; i_swtLocal1++) {
                int offset = 2 * (this.slots + i_swtLocal1);
                this.region(graphics, this.total + 5 + i_swtLocal1, 64, 64, x + this.positions[offset], y + this.positions[offset + 1]);
            }
        }
    }

}

