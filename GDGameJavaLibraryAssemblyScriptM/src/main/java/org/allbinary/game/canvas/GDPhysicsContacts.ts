// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.IdentityHashMap
// import org.jbox2d.dynamics.Body
// import org.jbox2d.dynamics.contacts.ContactEdge

// Preserve contacts that begin and end between two GDevelop event passes. 
@global export class GDPhysicsContacts extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDPhysicsContacts";
    }
    previous: IdentityHashMap | null = null;
    current: IdentityHashMap | null = null;

    jfields_GDPhysicsContacts(): void {
    this.previous = new IdentityHashMap().jinit_IdentityHashMap_0();
    this.current = new IdentityHashMap().jinit_IdentityHashMap_0();
    }

    jinit_GDPhysicsContacts_0(): GDPhysicsContacts {
        super.jinit_JObject_0();
        this.jfields_GDPhysicsContacts();
        return this;
    }
    

    begin(body: Body | null): void {
        if (JThrowable.pending !== null) return;
        this.previous!.clear(); if (JThrowable.pending !== null) return;
        for (let edge: ContactEdge | null = body!.getContactList(); (edge != null) && JThrowable.pending === null; edge = edge!.next) {
            if (edge!.contact!.isTouching()) { if (JThrowable.pending !== null) return;
                this.previous!.put(edge!.other, true); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.current!.clear(); if (JThrowable.pending !== null) return;
    }
    

    sample(body: Body | null): void {
        if (JThrowable.pending !== null) return;
        for (let edge: ContactEdge | null = body!.getContactList(); (edge != null) && JThrowable.pending === null; edge = edge!.next) {
            if (edge!.contact!.isTouching()) { if (JThrowable.pending !== null) return;
                this.current!.put(edge!.other, true); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    touching(other: Body | null, started: bool): bool {
        if (JThrowable.pending !== null) return false;
        return this.current!.containsKey(other) && (!started || !this.previous!.containsKey(other));
    }
}

