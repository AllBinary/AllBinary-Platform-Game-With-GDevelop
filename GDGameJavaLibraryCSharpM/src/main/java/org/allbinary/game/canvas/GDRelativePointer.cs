// Generated Code Do Not Modify

using System;
using System.Linq;
using GPoint = org.allbinary.graphics.GPoint;

namespace org.allbinary.game.canvas;

// Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
public class GDRelativePointer
{
    private const double DEFAULT_TOUCH_SPEED = 2.0;
    private bool activeField = false;
    private bool contact = false;
    private bool releaseWithContact = false;
    private int contactId = 0;
    private int x = 0;
    private int y = 0;
    private bool sampled = false;
    public double dx = 0.0;
    public double dy = 0.0;
    public double touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED;
    public virtual bool active()
    {
        return this.activeField;
    }

    public virtual void request(int mouseX, int mouseY)
    {
        if (this.activeField) {
            return;
        }
        this.activeField = true;
        this.releaseWithContact = this.contact;
        if (!this.contact) {
            this.x = mouseX;
            this.y = mouseY;
        }
        this.sampled = true;
        this.dx = 0.0;
        this.dy = 0.0;
    }

    public virtual void exit()
    {
        this.activeField = false;
        this.releaseWithContact = false;
        this.dx = 0.0;
        this.dy = 0.0;
    }

    public virtual void reset()
    {
        this.exit();
        this.contact = false;
        this.sampled = false;
        this.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED;
    }

    public virtual void pressed(int id, GPoint point)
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

    public virtual void moved(int id, GPoint point, bool ended)
    {
        if (!this.contact || id != this.contactId) {
            return;
        }
        if (this.activeField) {
            this.dx += (point.getX() - this.x) * this.touchSpeed;
            this.dy += (point.getY() - this.y) * this.touchSpeed;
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

    public virtual void hover(int mouseX, int mouseY)
    {
        if (!this.activeField || this.contact || this.sampled) {
            return;
        }
        this.dx += mouseX - this.x;
        this.dy += mouseY - this.y;
        this.x = mouseX;
        this.y = mouseY;
        this.sampled = true;
    }

    public virtual void finishFrame()
    {
        this.sampled = false;
        this.dx = 0.0;
        this.dy = 0.0;
    }

}

