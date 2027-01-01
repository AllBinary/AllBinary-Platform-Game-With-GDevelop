/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.graphics.GPoint;

/** Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. */
@groovy.transform.CompileStatic
final class GDRelativePointer {
    private static final double DEFAULT_TOUCH_SPEED = 2;

    private boolean active;

    private boolean contact;

    private boolean releaseWithContact;

    private int contactId;

    private int x;

    private int y;

    private boolean sampled;

    @groovy.transform.PackageScope double dx;

    @groovy.transform.PackageScope double dy;

    @groovy.transform.PackageScope double touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED;

    @groovy.transform.PackageScope boolean active() {
        return this.active;
    }

    @groovy.transform.PackageScope void request(final int mouseX, final int mouseY) {
        if (this.active) {
            return;
        }
        this.@active = true;
        this.@releaseWithContact = this.contact;
        if (!this.contact) {
            this.@x = mouseX;
            this.@y = mouseY;
        }
        this.@sampled = true;
        this.@dx = 0;
        this.@dy = 0;
    }

    @groovy.transform.PackageScope void exit() {
        this.@active = false;
        this.@releaseWithContact = false;
        this.@dx = 0;
        this.@dy = 0;
    }

    @groovy.transform.PackageScope void reset() {
        this.exit();
        this.@contact = false;
        this.@sampled = false;
        this.@touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED;
    }

    @groovy.transform.PackageScope void pressed(final int id, final GPoint point) {
        if (this.contact && this.contactId != id) {
            return;
        }
        this.@contact = true;
        this.@contactId = id;
        this.@x = point.getX();
        this.@y = point.getY();
        this.@sampled = true;
    }

    @groovy.transform.PackageScope void moved(final int id, final GPoint point, final boolean ended) {
        if (!this.contact || id != this.contactId) {
            return;
        }
        if (this.active) {
            this.@dx += (point.getX() - this.x) * this.touchSpeed;
            this.@dy += (point.getY() - this.y) * this.touchSpeed;
        }
        this.@x = point.getX();
        this.@y = point.getY();
        this.@sampled = true;
        if (ended) {
            this.@contact = false;
            if (this.releaseWithContact) {
                this.exit();
            }
        }
    }

    // Some desktop inputs only update the last pointer position when no button is held.
    @groovy.transform.PackageScope void hover(final int mouseX, final int mouseY) {
        if (!this.active || this.contact || this.sampled) {
            return;
        }
        this.@dx += mouseX - this.x;
        this.@dy += mouseY - this.y;
        this.@x = mouseX;
        this.@y = mouseY;
        this.@sampled = true;
    }

    @groovy.transform.PackageScope void finishFrame() {
        this.@sampled = false;
        this.@dx = 0;
        this.@dy = 0;
    }

}


