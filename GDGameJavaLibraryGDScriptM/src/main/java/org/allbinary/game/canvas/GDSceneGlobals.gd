# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDSceneGlobals
extends JObject

const jinterfaces_GDSceneGlobals = " "
const jclassname_GDSceneGlobals = "org.allbinary.game.canvas.GDSceneGlobals"
var anyKeyProcessorArray = null
var inputProcessorArray = null
var unmappedInputProcessorArray = null

func jfields_GDSceneGlobals():
    self.anyKeyProcessorArray = J.jnewarray(1, null)
    self.inputProcessorArray = J.jnewarray(InputFactory.getInstance_0().MAX, null)
    self.unmappedInputProcessorArray = J.jnewarray(InputFactory.getInstance_0().MAX, null)
    return self

func jinit_GDSceneGlobals_0():
    super.jinit_JObject_0()
    self.jfields_GDSceneGlobals()
    return self

