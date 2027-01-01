// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
class GDRelativePointer : JObjectBase
{
    bool active_GDRelativePointer;
    bool contact_GDRelativePointer;
    bool releaseWithContact_GDRelativePointer;
    int contactId_GDRelativePointer;
    int x_GDRelativePointer;
    int y_GDRelativePointer;
    bool sampled_GDRelativePointer;
    double dx;
    double dy;
    double touchSpeed;

    // Java field initializers run after the super constructor
    void jfields_GDRelativePointer()
    {
    
    
    
    
    
    
    
    
    
    this.touchSpeed = GDRelativePointer::DEFAULT_TOUCH_SPEED;
    }

    GDRelativePointer@ jinit_GDRelativePointer()
    {
        this.jfields_GDRelativePointer();
        return this;
    }
    

    bool active()
    {
        return this.active_GDRelativePointer;
    }
    

    void request(int mouseX, int mouseY)
    {
        if (this.active_GDRelativePointer) {
            return;
        }
        this.active_GDRelativePointer = true;
        this.releaseWithContact_GDRelativePointer = this.contact_GDRelativePointer;
        if (!this.contact_GDRelativePointer) {
            this.x_GDRelativePointer = mouseX;
            this.y_GDRelativePointer = mouseY;
        }
        this.sampled_GDRelativePointer = true;
        this.dx = 0.0;
        this.dy = 0.0;
    }
    

    void exit()
    {
        this.active_GDRelativePointer = false;
        this.releaseWithContact_GDRelativePointer = false;
        this.dx = 0.0;
        this.dy = 0.0;
    }
    

    void reset()
    {
        this.exit();
        this.contact_GDRelativePointer = false;
        this.sampled_GDRelativePointer = false;
        this.touchSpeed = GDRelativePointer::DEFAULT_TOUCH_SPEED;
    }
    

    void pressed(int id, GPoint@ point)
    {
        if (this.contact_GDRelativePointer && this.contactId_GDRelativePointer != id) {
            return;
        }
        this.contact_GDRelativePointer = true;
        this.contactId_GDRelativePointer = id;
        this.x_GDRelativePointer = point.getX();
        this.y_GDRelativePointer = point.getY();
        this.sampled_GDRelativePointer = true;
    }
    

    void moved(int id, GPoint@ point, bool ended)
    {
        if (!this.contact_GDRelativePointer || id != this.contactId_GDRelativePointer) {
            return;
        }
        if (this.active_GDRelativePointer) {
            this.dx += double((point.getX() - this.x_GDRelativePointer)) * this.touchSpeed;
            this.dy += double((point.getY() - this.y_GDRelativePointer)) * this.touchSpeed;
        }
        this.x_GDRelativePointer = point.getX();
        this.y_GDRelativePointer = point.getY();
        this.sampled_GDRelativePointer = true;
        if (ended) {
            this.contact_GDRelativePointer = false;
            if (this.releaseWithContact_GDRelativePointer) {
                this.exit();
            }
        }
    }
    

    void hover(int mouseX, int mouseY)
    {
        if (!this.active_GDRelativePointer || this.contact_GDRelativePointer || this.sampled_GDRelativePointer) {
            return;
        }
        this.dx += double(mouseX - this.x_GDRelativePointer);
        this.dy += double(mouseY - this.y_GDRelativePointer);
        this.x_GDRelativePointer = mouseX;
        this.y_GDRelativePointer = mouseY;
        this.sampled_GDRelativePointer = true;
    }
    

    void finishFrame()
    {
        this.sampled_GDRelativePointer = false;
        this.dx = 0.0;
        this.dy = 0.0;
    }
}

namespace GDRelativePointer
{
    const double DEFAULT_TOUCH_SPEED = 2.0;
}

