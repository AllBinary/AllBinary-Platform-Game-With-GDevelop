# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


# Preserve contacts that begin and end between two GDevelop event passes. 
class GDPhysicsContacts:

    def _init_fields(self) -> None:
        from java.util.IdentityHashMap import IdentityHashMap
        from org.jbox2d.dynamics.Body import Body
        self.previous: IdentityHashMap[Body, bool] = IdentityHashMap()
        self.current: IdentityHashMap[Body, bool] = IdentityHashMap()

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def begin(self, body: Body) -> None:
        from org.jbox2d.dynamics.Body import Body
        from org.jbox2d.dynamics.contacts.ContactEdge import ContactEdge
        self.previous.clear()
        edge = body.getContactList()
        while edge is not None:
            if java_predicate(edge.contact, "isTouching"):
                self.previous.put(edge.other, True)
            edge = edge.next
        self.current.clear()
    

    def sample(self, body: Body) -> None:
        from org.jbox2d.dynamics.Body import Body
        from org.jbox2d.dynamics.contacts.ContactEdge import ContactEdge
        edge = body.getContactList()
        while edge is not None:
            if java_predicate(edge.contact, "isTouching"):
                self.current.put(edge.other, True)
            edge = edge.next
    

    def touching(self, other: Body, started: bool) -> bool:
        from org.jbox2d.dynamics.Body import Body
        return self.current.containsKey(other) and (not (started) or not (self.previous.containsKey(other)))
# from java.util.IdentityHashMap import IdentityHashMap
# from org.jbox2d.dynamics.Body import Body
# from org.jbox2d.dynamics.contacts.ContactEdge import ContactEdge


