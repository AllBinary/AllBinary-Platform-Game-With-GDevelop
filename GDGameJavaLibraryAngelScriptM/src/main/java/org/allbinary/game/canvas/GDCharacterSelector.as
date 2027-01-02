// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// CharacterSelector carousel. The selected item is distinct from the currently focused card. 
class GDCharacterSelector : JObjectBase
{
    ArrayList@ cards_GDCharacterSelector;
    string[]@ labels_GDCharacterSelector;
    int[]@ bounds_GDCharacterSelector;
    string[]@[]@ animations_GDCharacterSelector;
    int focused_GDCharacterSelector;
    string selected_GDCharacterSelector;
    string lockedChoice_GDCharacterSelector;
    int64 selectedFrame_GDCharacterSelector;
    int64 lockedFrame_GDCharacterSelector;
    int64 inputFrame_GDCharacterSelector;

    // Java field initializers run after the super constructor
    void jfields_GDCharacterSelector()
    {
    @this.cards_GDCharacterSelector = ArrayList().jinit_ArrayList();
    
    
    
    
    this.selected_GDCharacterSelector = "";
    this.lockedChoice_GDCharacterSelector = "";
    this.selectedFrame_GDCharacterSelector = int64(-1);
    this.lockedFrame_GDCharacterSelector = int64(-1);
    this.inputFrame_GDCharacterSelector = int64(-1);
    }
    

    GDCharacterSelector@ jinit_GDCharacterSelector(string[]@ labels, int[]@ bounds, string[]@[]@ animations)
    {
        this.jfields_GDCharacterSelector();
        @this.labels_GDCharacterSelector = labels;
        @this.bounds_GDCharacterSelector = bounds;
        @this.animations_GDCharacterSelector = animations;
        return this;
    }
    

    void reset()
    {
        this.cards_GDCharacterSelector.clear();
        this.focused_GDCharacterSelector = 0;
        this.selected_GDCharacterSelector = "";
        this.lockedChoice_GDCharacterSelector = "";
        this.selectedFrame_GDCharacterSelector = int64(-1);
        this.lockedFrame_GDCharacterSelector = int64(-1);
        this.inputFrame_GDCharacterSelector = int64(-1);
    }
    

    int find(string id)
    {
        for (int index = 0; index < this.cards_GDCharacterSelector.size(); index++) {
            if ((id == (cast<GDCharacterSelector_Card>(this.cards_GDCharacterSelector.get(index))).id)) {
                return index;
            }
        }
        return -1;
    }
    

    void add(GDInstructionState@ state, GDCharacterSelector_Card@ card)
    {
        { auto@ jeach0 = this.animations_GDCharacterSelector; for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
            string[]@ frames = jeach0[jindex0];
            if (int(frames.length()) > 1 && (frames[0] == card.animation)) {
                @card.images = array<GDWorldImage@>(int(frames.length()) - 1);
                for (int i = 1; i < int(frames.length()); i++) {
                    auto jo1 = card.images; @jo1[i - 1] = state.worldImage(frames[i])[0];
                }
                break;
            }
        } }
        int index = this.find(card.id);
        if (index < 0) {
            this.cards_GDCharacterSelector.add(card);
        } else {
            this.cards_GDCharacterSelector.set(index, card);
        }
    }
    

    void confirm(GDCharacterSelector_Card@ card, int64 frame)
    {
        if (card.locked) {
            this.lockedChoice_GDCharacterSelector = card.id;
            this.lockedFrame_GDCharacterSelector = frame;
        } else {
            this.selected_GDCharacterSelector = card.id;
            this.selectedFrame_GDCharacterSelector = frame;
        }
    }
    

    void input(GDInstructionState@ state, GDGameLayer@ layer)
    {
        int64 frame = state.frameIndex();
        if (this.inputFrame_GDCharacterSelector == frame || this.cards_GDCharacterSelector.isEmpty() || !layer.isVisible()) {
            return;
        }
        this.inputFrame_GDCharacterSelector = frame;
        int hit = state.titleHit(layer, this.bounds_GDCharacterSelector);
        if (hit == 0 || state.justPressed("Left") || state.justPressed("a")) {
            this.focused_GDCharacterSelector = jrem(this.cards_GDCharacterSelector.size(), (this.focused_GDCharacterSelector + this.cards_GDCharacterSelector.size() - 1));
        } else if (hit == 1 || state.justPressed("Right") || state.justPressed("d")) {
            this.focused_GDCharacterSelector = jrem(this.cards_GDCharacterSelector.size(), (this.focused_GDCharacterSelector + 1));
        }
        if (hit == 2 || state.justPressed("Return") || state.justPressed("Space") || state.justPressed("NumpadReturn")) {
            this.confirm(cast<GDCharacterSelector_Card>(this.cards_GDCharacterSelector.get(this.focused_GDCharacterSelector)), frame);
        }
    }
    

    bool process(GDInstruction@ data, GDGameLayer@ layer, string operation)
    {
        int64 frame = data.state.frameIndex();
        if (("WasItemSelected" == operation) || ("WasLockedItemChosen" == operation)) {
            this.input(data.state, layer);
            return (("WasItemSelected" == operation) ? this.selectedFrame_GDCharacterSelector == frame : this.lockedFrame_GDCharacterSelector == frame);
        }
        string id = data.text(data.p(1));
        if (("AddItem" == operation)) {
            auto jo2 = data.state; auto jo3 = data.text(data.p(2)); auto jo4 = data.text(data.p(3)); this.add(jo2, GDCharacterSelector_Card().jinit_GDCharacterSelector_Card(id, jo3, jo4, data.text(data.p(4))));
            return true;
        }
        int index = this.find(id);
        if (index < 0) {
            return false;
        }
        GDCharacterSelector_Card@ card = cast<GDCharacterSelector_Card>(this.cards_GDCharacterSelector.get(index));
        { string jswitch0 = operation; int jcase0 = -1;
        switch (int(jswitch0.length())) {
        case 12: if (jswitch0 == "SetItemStats") { jcase0 = 0; } else if (jswitch0 == "IsItemLocked") { jcase0 = 5; } break;
        case 8: if (jswitch0 == "LockItem") { jcase0 = 1; } break;
        case 10: if (jswitch0 == "SelectItem") { jcase0 = 2; } else if (jswitch0 == "ChooseItem") { jcase0 = 4; } break;
        case 9: if (jswitch0 == "FocusItem") { jcase0 = 3; } break; }
        switch (jcase0) {
        case 0: {
                for (int i = 0; i < int(card.stats.length()); i++) {
                    card.stats[i] = Math::max(0, Math::min(100, int(Math::round(data.n(i + 2)))));
                }
                break;
            }
        case 1:
                card.locked = String::equalsIgnoreCase("yes", data.p(2)) || String::equalsIgnoreCase("true", data.p(2));
                card.price = int(jdoubleToInt(data.n(3)));
                break;
        case 2:
                this.selected_GDCharacterSelector = id;
                this.focused_GDCharacterSelector = index;
                break;
        case 3:
                this.focused_GDCharacterSelector = index;
                break;
        case 4:
                this.confirm(card, frame);
                break;
        case 5:
                return card.locked;
        default:
                return false;
        } }
        return true;
    }
    

    string selected()
    {
        return this.selected_GDCharacterSelector;
    }
    

    string lockedChoice()
    {
        return this.lockedChoice_GDCharacterSelector;
    }
    

    string focused()
    {
        return (this.cards_GDCharacterSelector.isEmpty() ? "" : (cast<GDCharacterSelector_Card>(this.cards_GDCharacterSelector.get(this.focused_GDCharacterSelector))).id);
    }
    

    void paint(Graphics@ g, int x, int y)
    {
        if (this.cards_GDCharacterSelector.isEmpty()) {
            return;
        }
        Font@ original = g.getFont();
        int color = g.getColor();
        {
            Throwable@ jfinally0;
            try {
            int center = x + this.bounds_GDCharacterSelector[0] / 2;
            GDSettingsDialog::box(g, x, y, this.bounds_GDCharacterSelector[0], this.bounds_GDCharacterSelector[1], int(0x14263e));
            g.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_BOLD, 32));
            GDSettingsDialog::center(g, this.labels_GDCharacterSelector[0], center, y + 66);
            for (int delta = -1; delta <= 1; delta++) {
                if (Math::abs(delta) >= this.cards_GDCharacterSelector.size()) {
                    continue;
                }
                GDCharacterSelector_Card@ card = cast<GDCharacterSelector_Card>(this.cards_GDCharacterSelector.get(Math::floorMod(this.focused_GDCharacterSelector + delta, this.cards_GDCharacterSelector.size())));
                int mid = center + delta * 258;
                int top = y + 128 + 28 * Math::abs(delta);
                int width = (delta == 0 ? 268 : 190);
                int height = (delta == 0 ? 362 : 304);
                GDSettingsDialog::box(g, mid - width / 2 - 3, top - 3, width + 6, height + 6, (delta == 0 ? int(0xe9c064) : int(0x344869)));
                GDSettingsDialog::box(g, mid - width / 2, top, width, height, int(0x223957));
                if (int(card.images.length()) > 0) {
                    GDWorldImage@ image = card.images[int((jrem(int64(int(card.images.length())), (System::currentTimeMillis() / 120))))];
                    int size = (delta == 0 ? 128 : 92);
                    int imageWidth = image.getSource().getWidth();
                    int imageHeight = image.getSource().getHeight();
                    int largest = Math::max(1, Math::max(imageWidth, imageHeight));
                    int w = (largest == -1 ? jdiv(largest, imageWidth * size) : imageWidth * size / largest);
                    int h = (largest == -1 ? jdiv(largest, imageHeight * size) : imageHeight * size / largest);
                    image.draw(g, mid - w / 2, top + 20 + (size - h) / 2, 0, w, h);
                }
                g.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_BOLD, 21));
                GDSettingsDialog::center(g, card.name, mid, top + height - 176);
                g.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_PLAIN, 15));
                GDSettingsDialog::center(g, card.description, mid, top + height - 148);
                for (int i = 0; i < int(card.stats.length()); i++) {
                    int row = top + height - 112 + 27 * i;
                    int start = mid - width / 2 + 82;
                    GDSettingsDialog::center(g, this.labels_GDCharacterSelector[i + 1], mid - width / 2 + 44, row);
                    GDSettingsDialog::box(g, start, row - 5, width - 100, 10, int(0x14263e));
                    GDSettingsDialog::box(g, start, row - 5, (width - 100) * card.stats[i] / 100, 10, int(0x50d6bc));
                }
                if (card.locked || (this.selected_GDCharacterSelector == card.id)) {
                    GDSettingsDialog::center(g, (card.locked ? this.labels_GDCharacterSelector[6] + " " + jstr(card.price) : this.labels_GDCharacterSelector[5]), mid, top + height - 24);
                }
            }
            g.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_BOLD, 23));
            GDCharacterSelector::button(g, this.bounds_GDCharacterSelector, 0, x, y, "<");
            GDCharacterSelector::button(g, this.bounds_GDCharacterSelector, 1, x, y, ">");
            GDCharacterSelector::button(g, this.bounds_GDCharacterSelector, 2, x, y, ((cast<GDCharacterSelector_Card>(this.cards_GDCharacterSelector.get(this.focused_GDCharacterSelector))).locked ? this.labels_GDCharacterSelector[6] : this.labels_GDCharacterSelector[4]));
            } catch {
                @jfinally0 = jcatch();
            }
            g.setFont(original);
            g.setColor(color);
            if (jfinally0 !is null) { jthrow(jfinally0); }
        }
    }
}

namespace GDCharacterSelector
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDCharacterSelector().jinit_GDCharacterSelector(array<string>(0), array<int>(0), array<string[]@>(0));
    }

    GDCharacterSelector@ jcell_EMPTY;
    GDCharacterSelector@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDCharacterSelector@ value) property { jclinit(); @jcell_EMPTY = value; }
    

    void button(Graphics@ g, int[]@ bounds, int index, int x, int y, string label)
    {
        int start = 2 + index * 4;
        int left = x + bounds[start];
        int top = y + bounds[start + 1];
        int width = bounds[start + 2];
        int height = bounds[start + 3];
        GDSettingsDialog::box(g, left, top, width, height, int(0x3967a0));
        GDSettingsDialog::center(g, label, left + width / 2, top + height / 2);
    }
}

class GDCharacterSelector_Card : JObjectBase
{
    string id;
    string name;
    string description;
    string animation;
    int[]@ stats;
    GDWorldImage@[]@ images;
    bool locked;
    int price;

    // Java field initializers run after the super constructor
    void jfields_GDCharacterSelector_Card()
    {
        
        
        
        
        @this.stats = array<int>(3);
        @this.images = array<GDWorldImage@>(0);
        
        
    }
        

        GDCharacterSelector_Card@ jinit_GDCharacterSelector_Card(string id, string name, string description, string animation)
        {
            this.jfields_GDCharacterSelector_Card();
            this.id = id;
            this.name = name;
            this.description = description;
            this.animation = animation;
            return this;
        }
}

