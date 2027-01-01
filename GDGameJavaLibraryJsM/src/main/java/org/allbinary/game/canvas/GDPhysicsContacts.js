/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { IdentityHashMap } from '../../../../java/util/IdentityHashMap.js';
//not GWT import const ContactEdge
//Current folder imports from return types, extended types, and scope (deduplicated)
// Preserve contacts that begin and end between two GDevelop event passes. 
export class GDPhysicsContacts extends Object {
    constructor() {
        super(...arguments);
        this.previous = new IdentityHashMap();
        this.current = new IdentityHashMap();
    }
    begin(body) {
        this.previous.clear();
        for (let edge = body.getContactList(); edge !=
            null; edge = edge.next) {
            if (edge.contact.isTouching()) {
                this.previous.put(edge.other, true);
            }
        }
        this.current.clear();
    }
    sample(body) {
        for (let edge = body.getContactList(); edge !=
            null; edge = edge.next) {
            if (edge.contact.isTouching()) {
                this.current.put(edge.other, true);
            }
        }
    }
    touching(other, started) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.current.containsKey(other) && (!started || !this.previous.containsKey(other));
    }
}
