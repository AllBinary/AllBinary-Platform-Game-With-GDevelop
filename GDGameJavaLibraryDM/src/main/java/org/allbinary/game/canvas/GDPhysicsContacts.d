// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDPhysicsContacts;

import jall;
static import java_util_IdentityHashMap;
static import org_jbox2d_dynamics_Body;
static import org_jbox2d_dynamics_contacts_ContactEdge;

//Preserve contacts that begin and end between two GDevelop event passes.
final class GDPhysicsContacts : JObjectBase
{
    alias IdentityHashMap = java_util_IdentityHashMap.IdentityHashMap;
    alias Body = org_jbox2d_dynamics_Body.Body;
    alias ContactEdge = org_jbox2d_dynamics_contacts_ContactEdge.ContactEdge;
    private IdentityHashMap previous; alias previous_jfield = previous;
    private IdentityHashMap current; alias current_jfield = current;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDPhysicsContacts()
{
    this.previous = new IdentityHashMap();
    this.current = new IdentityHashMap();
}

this()
{
    this.jfields_GDPhysicsContacts();
}
    

    void begin(Body body_)
    {
        this.previous.clear();
        for (ContactEdge edge = body_.getContactList(); edge !is null; edge = edge.next) {
            if (edge.contact.isTouching()) {
                this.previous.put(edge.other, Boolean.TRUE);
            }
        }
        this.current.clear();
    }
    

    void sample(Body body_)
    {
        for (ContactEdge edge = body_.getContactList(); edge !is null; edge = edge.next) {
            if (edge.contact.isTouching()) {
                this.current.put(edge.other, Boolean.TRUE);
            }
        }
    }
    

    bool touching(Body other, bool started)
    {
        return this.current.containsKey(other) && (!started || !this.previous.containsKey(other));
    }
}

