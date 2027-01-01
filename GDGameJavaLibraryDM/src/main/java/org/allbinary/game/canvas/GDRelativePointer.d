// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDRelativePointer;

import jall;
static import org_allbinary_graphics_GPoint;

//Relative movement from the input already delivered to a scene. Never captures or warps the system cursor.
final class GDRelativePointer : JObjectBase
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    private bool active_jfield;
    private bool contact; alias contact_jfield = contact;
    private bool releaseWithContact; alias releaseWithContact_jfield = releaseWithContact;
    private int contactId; alias contactId_jfield = contactId;
    private int x; alias x_jfield = x;
    private int y; alias y_jfield = y;
    private bool sampled; alias sampled_jfield = sampled;
    double dx = 0; alias dx_jfield = dx;
    double dy = 0; alias dy_jfield = dy;
    double touchSpeed; alias touchSpeed_jfield = touchSpeed;
    enum double DEFAULT_TOUCH_SPEED = 2.0;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDRelativePointer()
{
    this.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED;
}

this()
{
    this.jfields_GDRelativePointer();
}
    

    bool active()
    {
        return this.active_jfield;
    }
    

    void request(int mouseX, int mouseY)
    {
        if (this.active_jfield) {
            return;
        }
        this.active_jfield = true;
        this.releaseWithContact = this.contact;
        if (!this.contact) {
            this.x = mouseX;
            this.y = mouseY;
        }
        this.sampled = true;
        this.dx = 0.0;
        this.dy = 0.0;
    }
    

    void exit()
    {
        this.active_jfield = false;
        this.releaseWithContact = false;
        this.dx = 0.0;
        this.dy = 0.0;
    }
    

    void reset()
    {
        this.exit();
        this.contact = false;
        this.sampled = false;
        this.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED;
    }
    

    void pressed(int id, GPoint point)
    {
        if (this.contact && this.contactId != id) {
            return;
        }
        this.contact = true;
        this.contactId = id;
        this.x = point.getX();
        this.y = point.getY();
        this.sampled = true;
    }
    

    void moved(int id, GPoint point, bool ended)
    {
        if (!this.contact || id != this.contactId) {
            return;
        }
        if (this.active_jfield) {
            this.dx += cast(double) ((point.getX() - this.x)) * this.touchSpeed;
            this.dy += cast(double) ((point.getY() - this.y)) * this.touchSpeed;
        }
        this.x = point.getX();
        this.y = point.getY();
        this.sampled = true;
        if (ended) {
            this.contact = false;
            if (this.releaseWithContact) {
                this.exit();
            }
        }
    }
    

    void hover(int mouseX, int mouseY)
    {
        if (!this.active_jfield || this.contact || this.sampled) {
            return;
        }
        this.dx += mouseX - this.x;
        this.dy += mouseY - this.y;
        this.x = mouseX;
        this.y = mouseY;
        this.sampled = true;
    }
    

    void finishFrame()
    {
        this.sampled = false;
        this.dx = 0.0;
        this.dy = 0.0;
    }
}

