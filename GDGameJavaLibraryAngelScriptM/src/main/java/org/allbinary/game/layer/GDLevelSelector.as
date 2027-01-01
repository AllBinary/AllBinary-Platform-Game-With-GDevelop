// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Grid and map buttons use the authored tile order, including snake layouts. 
class GDLevelSelector : JObjectBase
{
    int[]@ positions_GDLevelSelector;
    int total_GDLevelSelector;
    int slots_GDLevelSelector;
    Image@[]@ atlas_GDLevelSelector;
    bool showStars_GDLevelSelector;
    JObject@[]@ stars_GDLevelSelector;
    int unlocked;
    int chosen;
    int page;

    // Java field initializers run after the super constructor
    void jfields_GDLevelSelector()
    {
    
    
    
    
    
    @this.stars_GDLevelSelector = array<JObject@>(0);
    
    
    
    }
    

    GDLevelSelector@ jinit_GDLevelSelector()
    {
        this.jfields_GDLevelSelector();
        @this.positions_GDLevelSelector = array<int>(0);
        this.total_GDLevelSelector = 0;
        this.slots_GDLevelSelector = 0;
        @this.atlas_GDLevelSelector = array<Image@>(0);
        this.showStars_GDLevelSelector = false;
        return this;
    }
    

    GDLevelSelector@ jinit_GDLevelSelector(string resource, int count, int available, bool showStars, int[]@ positions)
    {
        this.jfields_GDLevelSelector();
        @this.positions_GDLevelSelector = positions;
        this.total_GDLevelSelector = count;
        this.unlocked = available;
        this.slots_GDLevelSelector = int(positions.length()) / 2 - 3;
        this.showStars_GDLevelSelector = showStars;
        @this.atlas_GDLevelSelector = array<Image@> = {GDWorldImage::load(resource)};
        return this;
    }
    

    void setStars(JObject@[]@ values)
    {
        @this.stars_GDLevelSelector = values;
    }
    

    void goToLevel(int level)
    {
        if (this.slots_GDLevelSelector > 0) {
            this.page = (this.slots_GDLevelSelector == -1 ? jdiv(this.slots_GDLevelSelector, Math::max(0, Math::min(level, this.total_GDLevelSelector) - 1)) : Math::max(0, Math::min(level, this.total_GDLevelSelector) - 1) / this.slots_GDLevelSelector);
        }
    }
    

    void click(int x, int y)
    {
        for (int i = 0; i < this.slots_GDLevelSelector + 2; i++) {
            int dx = x - this.positions_GDLevelSelector[i * 2];
            int dy = y - this.positions_GDLevelSelector[i * 2 + 1];
            int size = (i < this.slots_GDLevelSelector ? 96 : 64);
            if (dx < 0 || dy < 0 || dx >= size || dy >= size) {
                continue;
            }
            if (i == this.slots_GDLevelSelector) {
                this.page = Math::max(0, this.page - 1);
            } else if (i > this.slots_GDLevelSelector) {
                if ((this.page + 1) * this.slots_GDLevelSelector < this.total_GDLevelSelector) {
                    this.page++;
                }
            } else {
                int level = this.page * this.slots_GDLevelSelector + i + 1;
                if (level <= this.unlocked && level <= this.total_GDLevelSelector) {
                    this.chosen = level;
                }
            }
            return;
        }
    }
    

    void region(Graphics@ graphics, int index, int width, int height, int x, int y)
    {
        graphics.drawRegion(this.atlas_GDLevelSelector[0], index % 10 * 96, index / 10 * 96, width, height, 0, x, y, Graphics::TOP | Graphics::LEFT);
    }
    

    void paint(Graphics@ graphics, int x, int y)
    {
        for (int i = 0; i < this.slots_GDLevelSelector; i++) {
            int level = this.page * this.slots_GDLevelSelector + i + 1;
            if (level > this.total_GDLevelSelector) {
                break;
            }
            int left = x + this.positions_GDLevelSelector[2 * i];
            int top = y + this.positions_GDLevelSelector[2 * i + 1];
            this.region(graphics, (level <= this.unlocked ? level : 0), 96, 96, left, top);
            if (this.showStars_GDLevelSelector) {
                int score = (level <= int(this.stars_GDLevelSelector.length()) && (cast<Number>(this.stars_GDLevelSelector[level - 1]) !is null) ? (cast<Number>(this.stars_GDLevelSelector[level - 1])).intValue() : 0);
                this.region(graphics, this.total_GDLevelSelector + 1 + Math::max(0, Math::min(3, score)), 91, 35, left + 2, top + 98);
            }
        }
        if (this.total_GDLevelSelector > this.slots_GDLevelSelector) {
            this.region(graphics, this.total_GDLevelSelector + 7 + this.page, 96, 40, x + this.positions_GDLevelSelector[int(this.positions_GDLevelSelector.length()) - 2], y + this.positions_GDLevelSelector[int(this.positions_GDLevelSelector.length()) - 1]);
            for (int i = 0; i < 2; i++) {
                int offset = 2 * (this.slots_GDLevelSelector + i);
                this.region(graphics, this.total_GDLevelSelector + 5 + i, 64, 64, x + this.positions_GDLevelSelector[offset], y + this.positions_GDLevelSelector[offset + 1]);
            }
        }
    }
}

namespace GDLevelSelector
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NONE = GDLevelSelector().jinit_GDLevelSelector();
    }

    GDLevelSelector@ jcell_NONE;
    GDLevelSelector@ get_NONE() property { jclinit(); return jcell_NONE; }
    void set_NONE(GDLevelSelector@ value) property { jclinit(); @jcell_NONE = value; }
}

