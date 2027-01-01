/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.java.util.HashMap
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import _root_.org.json.me.JSONArray
import _root_.org.json.me.JSONObject

/** Local save slots for primitive scene variables and sprite placements. */
final class GDSceneSave {
    import _root_.org.allbinary.game.canvas.GDSceneSave.{*}

    private val settings : HashMap[String, Profiles] = new HashMap()

    private var saveFrame : Long = -1

    private var loadFrame : Long = -1

    private var lastSave : Long = -1

    private var lastLoad : Long = -1

    private var saved : Boolean = scala.compiletime.uninitialized

    private var loaded : Boolean = scala.compiletime.uninitialized

    def clear() : Unit = {
        this.saveFrame = -1
        this.loadFrame = -1
        this.lastSave = -1
        this.lastLoad = -1
        this.settings.clear()
    }

    def configure(name : String, standard : Boolean, profiles : String) : Unit = {
        this.settings.put(name, new Profiles(standard, profiles))
    }

    def completed(save : Boolean, success : Boolean, frame : Long) : Boolean = {
        return (if (save) (this.saveFrame == frame) && (this.saved == success) else (this.loadFrame == frame) && (this.loaded == success))
    }

    def elapsed(save : Boolean, now : Long) : Double = {
        val `then` : Long = (if (save) this.lastSave else this.lastLoad)
        return (if (`then` < 0) (-1).toDouble else (now - `then`) * 0.001)
    }

    private def allowed(variable : String, profile : String) : Boolean = {
        if (this.settings.containsKey(variable)) {
            return this.settings.get(variable).allows(profile)
        }
        return profile.isEmpty() || GDSceneSave.DEFAULT.equals(profile)
    }

    private def variables(vars : GDInstructionVariables, scope : Object, names : ArrayList[String], profile : String, data : JSONObject, save : Boolean) : Unit = {

        {
            val iterator_N91687 = names.iterator()
            while (iterator_N91687.hasNext()) {
                val name : String = iterator_N91687.next().asInstanceOf[String]
                scala.util.boundary { (continue_N91687 : scala.util.boundary.Label[Unit]) ?=>
                    if (!this.allowed(name, profile)) {
                        scala.util.boundary.break()(using continue_N91687)
                    }
                    if (save) {
                        val value : Object = vars.get(scope, name)
                        if ((value.isInstanceOf[Number] || value.isInstanceOf[String]) || value.isInstanceOf[_root_.java.lang.Boolean]) {
                            data.put(name, value)
                        }
                    } else if (data.has(name)) {
                        vars.set(scope, name, data.get(name))
                    }
                }
            }
        }
    }

    def run(state : GDInstructionState, scene : GDSceneGlobals, globals : GDGlobals, definition : Definition, slot : String, profile : String, save : Boolean, client : AbeClientInformationInterface) : Boolean = {
        val name : String = "GDState_" + slot.replace('/', '_').replace('\\', '_')
        try {
            var data : JSONObject = null
            if (save) {
                data = new JSONObject()
                data.put("globals", new JSONObject())
                data.put("scene", new JSONObject())
                data.put("sprites", new JSONObject())
            } else {
                data = state.load(name, client, false).getJSONObject("snapshot").getJSONObject("value")
            }
            this.variables(state.variables, globals, definition.globals, profile, data.getJSONObject("globals"), save)
            this.variables(state.variables, scene, definition.locals, profile, data.getJSONObject("scene"), save)
            val sprites : JSONObject = data.getJSONObject("sprites")

            {
                val iterator_N94929 = definition.types.keySet().iterator()
                while (iterator_N94929.hasNext()) {
                    val `type` : String = iterator_N94929.next().asInstanceOf[String]
                    scala.util.boundary { (continue_N94929 : scala.util.boundary.Label[Unit]) ?=>
                        if (!definition.profiles.get(`type`).allows(profile)) {
                            scala.util.boundary.break()(using continue_N94929)
                        }
                        val factory : GDExtensionObjectList = definition.types.get(`type`)
                        if (save) {
                            sprites.put(`type`, GDSceneSave.capture(factory))
                        } else if (sprites.has(`type`)) {
                            GDSceneSave.restore(state, factory, sprites.getJSONArray(`type`))
                        }
                    }
                }
            }
            if (save) {
                state.storeValue(name, new JSONObject(), "snapshot", data, client)
                this.lastSave = state.sceneTime()
                this.saved = true
            } else {
                this.lastLoad = state.sceneTime()
                this.loaded = true
            }
        } catch {
            case breakException: scala.util.boundary.Break[?] => throw breakException
            case failure : Exception => {
                if (save) {
                    this.saved = false
                } else {
                    this.loaded = false
                }
            }
        }
        if (save) {
            this.saveFrame = state.frameIndex()
        } else {
            this.loadFrame = state.frameIndex()
        }
        return (if (save) this.saved else this.loaded)
    }

}

object GDSceneSave {
    private val DEFAULT : String = "default"

    final class Profiles(param_standard : Boolean, param_names : String) {

        private[GDSceneSave] var standard : Boolean = scala.compiletime.uninitialized

        private[GDSceneSave] var names : Array[String] = scala.compiletime.uninitialized

        //Constructor
        {
            val standard : Boolean = param_standard
            val names : String = param_names
            this.standard = standard
            this.names = names.split(",")
        }

        def allows(profile : String) : Boolean = {

            {
                val array_N89407 = profile.split(",")
                var index_N89407 : Int = 0
                while (index_N89407 < array_N89407.length) {
                    val candidate : String = array_N89407(index_N89407)
                    index_N89407 += 1
                    scala.util.boundary { (continue_N89407 : scala.util.boundary.Label[Unit]) ?=>
                        val value : String = candidate.trim()
                        if ((value.isEmpty() || GDSceneSave.DEFAULT.equals(value)) && this.standard) {
                            return true
                        }
                        if (value.isEmpty()) {
                            scala.util.boundary.break()(using continue_N89407)
                        }

                        {
                            val array_N89590 = this.names
                            var index_N89590 : Int = 0
                            while (index_N89590 < array_N89590.length) {
                                val name : String = array_N89590(index_N89590)
                                index_N89590 += 1
                                if (value.equals(name.trim())) {
                                    return true
                                }
                            }
                        }
                    }
                }
            }
            return false
        }

    }

    final class Definition {

        private[GDSceneSave] val profiles : HashMap[String, Profiles] = new HashMap()

        private[GDSceneSave] val types : HashMap[String, GDExtensionObjectList] = new HashMap()

        private[GDSceneSave] val globals : ArrayList[String] = new ArrayList()

        private[GDSceneSave] val locals : ArrayList[String] = new ArrayList()

        def variable(name : String, global : Boolean) : Unit = {
            if (global) {
                this.globals.add(name)
            } else {
                this.locals.add(name)
            }
        }

        def anyType(name : String, factory : GDExtensionObjectList, standard : Boolean, profiles : String) : Unit = {
            this.profiles.put(name, new Profiles(standard, profiles))
            this.types.put(name, factory)
        }

    }

    private def capture(factory : GDExtensionObjectList) : JSONArray = {
        val records : JSONArray = new JSONArray()

        {
            var i : Int = 0
            while (i < factory.instances.size()) {
                scala.util.boundary { (continue_N92333 : scala.util.boundary.Label[Unit]) ?=>
                    val layer : GDGameLayer = factory.instances.get(i).asInstanceOf[GDGameLayer]
                    if (layer.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N92333)
                    }
                    val anyType : GDObject = layer.gdObject
                    val row : JSONObject = new JSONObject()
                    row.put("x", anyType.X())
                    row.put("y", anyType.Y())
                    row.put("angle", anyType.Angle().toInt)
                    row.put("animation", anyType.animation)
                    row.put("z", anyType.zOrder)
                    row.put("layer", anyType.gdLayerName)
                    row.put("visible", layer.isVisible())
                    records.put(row)
                }
                i += 1
            }
        }
        return records
    }

    private def restore(state : GDInstructionState, factory : GDExtensionObjectList, records : JSONArray) : Unit = {

        {
            var i : Int = factory.instances.size() - 1
            while (i >= records.length()) {
                (factory.instances.get(i).asInstanceOf[GDGameLayer]).setDestroyed(true)
                i -= 1
            }
        }

        {
            var i : Int = 0
            while (i < records.length()) {
                val row : JSONObject = records.getJSONObject(i)
                val x : Int = row.getInt("x")
                val y : Int = row.getInt("y")
                val layerName : String = row.getString("layer")
                val layer : GDGameLayer = (if (i < factory.instances.size()) factory.instances.get(i).asInstanceOf[GDGameLayer] else factory.create(state, x, y, layerName))
                val anyType : GDObject = layer.gdObject
                anyType.gdLayerName = layerName
                anyType.zOrder = row.getInt("z")
                layer.setPosition(x, y, anyType.zOrder)
                layer.updateGDObject(0)
                if (anyType.setAnimationByIndex(row.getInt("animation"))) {
                    layer.resetAnimation()
                }
                anyType.setAngle(row.getInt("angle").toShort, layer)
                if (state.hasPhysics()) {
                    state.physics().restorePlacement(layer)
                }
                layer.setVisible(row.getBoolean("visible"))
                i += 1
            }
        }
    }

}


