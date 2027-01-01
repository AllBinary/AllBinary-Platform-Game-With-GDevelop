// Generated Code Do Not Modify
module org_allbinary_game_layer_GDLevelSelector;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_layer_GDWorldImage;

//Grid and map buttons use the authored tile order, including snake layouts.
final class GDLevelSelector : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    private int[] positions; alias positions_jfield = positions;
    private int total; alias total_jfield = total;
    private int slots; alias slots_jfield = slots;
    private Image[] atlas; alias atlas_jfield = atlas;
    private bool showStars; alias showStars_jfield = showStars;
    private JObject[] stars; alias stars_jfield = stars;
    int unlocked; alias unlocked_jfield = unlocked;
    int chosen; alias chosen_jfield = chosen;
    int page; alias page_jfield = page;
    private static __gshared GDLevelSelector jcell_NONE;
    static ref GDLevelSelector NONE() { jclinit(); return jcell_NONE; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NONE = new GDLevelSelector();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDLevelSelector()
{
    this.stars = jnewArray!(JObject[])(0);
}
    

    this()
    {
        this.jfields_GDLevelSelector();
        this.positions = jnewArray!(int[])(0);
        this.total = 0;
        this.slots = 0;
        this.atlas = jnewArray!(Image[])(0);
        this.showStars = false;
    }
    

    this(string resource, int count, int available, bool showStars, int[] positions)
    {
        this.jfields_GDLevelSelector();
        this.positions = positions;
        this.total = count;
        this.unlocked = available;
        this.slots = cast(int) positions.length / 2 - 3;
        this.showStars = showStars;
        this.atlas = jtyped(cast(Image[])[GDWorldImage.load(resource)]);
    }
    

    void setStars(JObject[] values)
    {
        this.stars = values;
    }
    

    void goToLevel(int level)
    {
        if (this.slots > 0) {
            this.page = jdiv(Math.max(0, Math.min(level, this.total) - 1), this.slots);
        }
    }
    

    void click(int x, int y)
    {
        for (int i = 0; i < this.slots + 2; i++) {
            int dx = x - this.positions[i * 2];
            int dy = y - this.positions[i * 2 + 1];
            int size = (i < this.slots ? 96 : 64);
            if (dx < 0 || dy < 0 || dx >= size || dy >= size) {
                continue;
            }
            if (i == this.slots) {
                this.page = Math.max(0, this.page - 1);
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
    

    void paint(Graphics graphics, int x, int y)
    {
        for (int i = 0; i < this.slots; i++) {
            int level = this.page * this.slots + i + 1;
            if (level > this.total) {
                break;
            }
            int left = x + this.positions[2 * i];
            int top = y + this.positions[2 * i + 1];
            this.region(graphics, (level <= this.unlocked ? level : 0), 96, 96, left, top);
            if (this.showStars) {
                int score = (level <= cast(int) this.stars.length && (jcast!(Number)(this.stars[level - 1]) !is null) ? (jcast!(Number)(this.stars[level - 1])).intValue() : 0);
                this.region(graphics, this.total + 1 + Math.max(0, Math.min(3, score)), 91, 35, left + 2, top + 98);
            }
        }
        if (this.total > this.slots) {
            this.region(graphics, this.total + 7 + this.page, 96, 40, x + this.positions[cast(int) this.positions.length - 2], y + this.positions[cast(int) this.positions.length - 1]);
            for (int i = 0; i < 2; i++) {
                int offset = 2 * (this.slots + i);
                this.region(graphics, this.total + 5 + i, 64, 64, x + this.positions[offset], y + this.positions[offset + 1]);
            }
        }
    }
}

