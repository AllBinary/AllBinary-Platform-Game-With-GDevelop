// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Preserve contacts that begin and end between two GDevelop event passes. 
::GDPhysicsContacts <- class(::JObject) {
    static jclassname = "GDPhysicsContacts";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    previous = null;
    current = null;

    function initFields_GDPhysicsContacts() {
        this.previous = ::IdentityHashMap().jinit_IdentityHashMap_0();
        this.current = ::IdentityHashMap().jinit_IdentityHashMap_0();
    }

    function jinit_GDPhysicsContacts_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPhysicsContacts();
        return this;
    }
    

    function begin_1(body) {
        this.previous.clear_0();
        for (local edge = body.getContactList_0(); (edge != null); edge = edge.next) {
            if (edge.contact.isTouching_0()) {
                this.previous.put_2(edge.other, true);
            }
        }
        this.current.clear_0();
    }
    

    function sample_1(body) {
        for (local edge = body.getContactList_0(); (edge != null); edge = edge.next) {
            if (edge.contact.isTouching_0()) {
                this.current.put_2(edge.other, true);
            }
        }
    }
    

    function touching_2(other, started) {
        return (this.current.containsKey_1(other) && ((!started || !this.previous.containsKey_1(other))));
    }
}


