# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDPhysicsContacts
extends JObject

const jinterfaces_GDPhysicsContacts = " "
const jclassname_GDPhysicsContacts = "org.allbinary.game.canvas.GDPhysicsContacts"
var previous_pGDPhysicsContacts = null
var current_pGDPhysicsContacts = null

func jfields_GDPhysicsContacts():
    self.previous_pGDPhysicsContacts = IdentityHashMap.new().jinit_IdentityHashMap_0()
    self.current_pGDPhysicsContacts = IdentityHashMap.new().jinit_IdentityHashMap_0()
    return self

func jinit_GDPhysicsContacts_0():
    super.jinit_JObject_0()
    self.jfields_GDPhysicsContacts()
    return self

func begin_1(body):
    self.previous_pGDPhysicsContacts.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var edge = body.getContactList_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        while ((edge != null)):
            if edge.contact.isTouching_0():
                self.previous_pGDPhysicsContacts.put_2(edge.other, true)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            edge = edge.next
    if jexc_pending[0] and JThrowable.pending != null: return
    self.current_pGDPhysicsContacts.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func sample_1(body):
    if true:
        var edge = body.getContactList_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        while ((edge != null)):
            if edge.contact.isTouching_0():
                self.current_pGDPhysicsContacts.put_2(edge.other, true)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            edge = edge.next
    if jexc_pending[0] and JThrowable.pending != null: return

func touching_2(other, started):
    var jcN95642 = self.current_pGDPhysicsContacts.containsKey_1(other)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN95642 and (((not started) or (not self.previous_pGDPhysicsContacts.containsKey_1(other)))))

