// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Preserve contacts that begin and end between two GDevelop event passes. 
class GDPhysicsContacts : JObjectBase
{
    IdentityHashMap@ previous_GDPhysicsContacts;
    IdentityHashMap@ current_GDPhysicsContacts;

    // Java field initializers run after the super constructor
    void jfields_GDPhysicsContacts()
    {
    @this.previous_GDPhysicsContacts = IdentityHashMap().jinit_IdentityHashMap();
    @this.current_GDPhysicsContacts = IdentityHashMap().jinit_IdentityHashMap();
    }

    GDPhysicsContacts@ jinit_GDPhysicsContacts()
    {
        this.jfields_GDPhysicsContacts();
        return this;
    }
    

    void begin(Body@ body)
    {
        this.previous_GDPhysicsContacts.clear();
        for (ContactEdge@ edge = body.getContactList(); edge !is null; @edge = edge.next) {
            if (edge.contact.isTouching()) {
                this.previous_GDPhysicsContacts.put(edge.other, Boolean::TRUE);
            }
        }
        this.current_GDPhysicsContacts.clear();
    }
    

    void sample(Body@ body)
    {
        for (ContactEdge@ edge = body.getContactList(); edge !is null; @edge = edge.next) {
            if (edge.contact.isTouching()) {
                this.current_GDPhysicsContacts.put(edge.other, Boolean::TRUE);
            }
        }
    }
    

    bool touching(Body@ other, bool started)
    {
        return this.current_GDPhysicsContacts.containsKey(other) && (!started || !this.previous_GDPhysicsContacts.containsKey(other));
    }
}

