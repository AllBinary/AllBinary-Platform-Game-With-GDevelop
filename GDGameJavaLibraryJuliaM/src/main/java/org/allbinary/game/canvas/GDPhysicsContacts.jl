# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.IdentityHashMap
# java-import org.jbox2d.dynamics.Body
# java-import org.jbox2d.dynamics.contacts.ContactEdge

# Preserve contacts that begin and end between two GDevelop event passes. 
mutable struct GDPhysicsContacts <: JObject
    previous_pGDPhysicsContacts::Any
    current_pGDPhysicsContacts::Any
    GDPhysicsContacts() = new(nothing, nothing)
end


function initFieldsGDPhysicsContacts(this::GDPhysicsContacts)
    this.previous_pGDPhysicsContacts = AllBinary.newIdentityHashMap()
    this.current_pGDPhysicsContacts = AllBinary.newIdentityHashMap()
    nothing
end

function initGDPhysicsContacts(this::GDPhysicsContacts)
    initFieldsGDPhysicsContacts(this)
end

function newGDPhysicsContacts()
    this = GDPhysicsContacts()
    initGDPhysicsContacts(this)
    this
end


function begin_(this::GDPhysicsContacts, body::jOverloadType(:Body))
        AllBinary.clear(this.previous_pGDPhysicsContacts)
        let
            local edge = AllBinary.getContactList(body)
            while edge !== nothing
            if AllBinary.isTouching(edge.contact)
                AllBinary.put(this.previous_pGDPhysicsContacts, edge.other, true)
            end
                edge = edge.next
            end
        end
        AllBinary.clear(this.current_pGDPhysicsContacts)
        nothing
end


function sample(this::GDPhysicsContacts, body::jOverloadType(:Body))
        let
            local edge = AllBinary.getContactList(body)
            while edge !== nothing
            if AllBinary.isTouching(edge.contact)
                AllBinary.put(this.current_pGDPhysicsContacts, edge.other, true)
            end
                edge = edge.next
            end
        end
        nothing
end


function touching(this::GDPhysicsContacts, other::jOverloadType(:Body), started)
        return AllBinary.containsKey(this.current_pGDPhysicsContacts, other) && (!started || !AllBinary.containsKey(this.previous_pGDPhysicsContacts, other))
end

