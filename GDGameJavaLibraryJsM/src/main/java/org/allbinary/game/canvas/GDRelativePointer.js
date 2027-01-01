/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
//not GWT import const GPoint
//Current folder imports from return types, extended types, and scope (deduplicated)
// Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
export class GDRelativePointer extends Object {
    constructor() {
        super(...arguments);
        this.active_ = false;
        this.contact = false;
        this.releaseWithContact = false;
        this.contactId = 0;
        this.x = 0;
        this.y = 0;
        this.sampled = false;
        this.dx = 0.0;
        this.dy = 0.0;
        this.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED;
    }
    active() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.active_;
    }
    request(mouseX, mouseY) {
        if (this.active_) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.active_ = true;
        this.releaseWithContact = this.contact;
        if (!this.contact) {
            this.x = mouseX;
            this.y = mouseY;
        }
        this.sampled = true;
        this.dx = 0;
        this.dy = 0;
    }
    exit() {
        this.active_ = false;
        this.releaseWithContact = false;
        this.dx = 0;
        this.dy = 0;
    }
    reset() {
        this.exit();
        this.contact = false;
        this.sampled = false;
        this.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED;
    }
    pressed(id, point) {
        if (this.contact && this.contactId != id) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.contact = true;
        this.contactId = id;
        this.x = point.getX();
        this.y = point.getY();
        this.sampled = true;
    }
    moved(id, point, ended) {
        if (!this.contact || id != this.contactId) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.active_) {
            this.dx += (point.getX() - this.x | 0) * this.touchSpeed;
            this.dy += (point.getY() - this.y | 0) * this.touchSpeed;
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
    hover(mouseX, mouseY) {
        if (!this.active_ || this.contact || this.sampled) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.dx += mouseX - this.x | 0;
        this.dy += mouseY - this.y | 0;
        this.x = mouseX;
        this.y = mouseY;
        this.sampled = true;
    }
    finishFrame() {
        this.sampled = false;
        this.dx = 0;
        this.dy = 0;
    }
}
GDRelativePointer.DEFAULT_TOUCH_SPEED = 2;
