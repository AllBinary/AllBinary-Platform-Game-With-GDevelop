/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.java.util.HashMap
import _root_.java.util.Random
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject

/** Event extension implemented with tile coordinates. Positive cells are one-based room IDs. */
final class GDDungeonGenerator(param_width : Int, param_height : Int, param_random : Random) {
    import _root_.org.allbinary.game.canvas.GDDungeonGenerator.{CORRIDOR as _, FLOOR as _, *}
    def CORRIDOR : Int = _root_.org.allbinary.game.canvas.GDDungeonGenerator.CORRIDOR
    def FLOOR : Int = _root_.org.allbinary.game.canvas.GDDungeonGenerator.FLOOR

    private var random : Random = scala.compiletime.uninitialized

    var width : Int = scala.compiletime.uninitialized

    var height : Int = scala.compiletime.uninitialized

    var tiles : Array[Int] = scala.compiletime.uninitialized

    val rooms_GDDungeonGenerator : ArrayList[Array[Int]] = new ArrayList()

    var steps : Int = scala.compiletime.uninitialized

    var restarts : Int = scala.compiletime.uninitialized

    //Constructor
    {
        val width : Int = param_width
        val height : Int = param_height
        val random : Random = param_random
        if (((width < 3) || (height < 3)) || (width > (GDDungeonGenerator.MAX_CELLS / height))) {
            throw new IllegalArgumentException("Invalid dungeon grid")
        }
        this.width = width
        this.height = height
        this.tiles = new Array[Int](width * height)
        this.random = random
    }

    private def range(min : Int, max : Int) : Int = {
        return min + this.random.nextInt(Math.max(1, (max - min) + 1))
    }

    private def free(x : Int, y : Int, w : Int, h : Int) : Boolean = {

        {
            var row : Int = y - 1
            while (row <= (y + h)) {

                {
                    var col : Int = x - 1
                    while (col <= (x + w)) {
                        if (this.tiles((row * this.width) + col) != 0) {
                            return false
                        }
                        col += 1
                    }
                }
                row += 1
            }
        }
        return true
    }

    def rooms(count : Int, minW : Int, maxW : Int, minH : Int, maxH : Int, attempts : Int, thickness : Int, loop : Boolean, extra : Int) : Unit = {
        if ((minW > (this.width - 2)) || (minH > (this.height - 2))) {
            return
        }

        {
            var attempt : Int = 0
            while ((attempt < attempts) && (this.rooms_GDDungeonGenerator.size() < count)) {
                scala.util.boundary { (continue_N90679 : scala.util.boundary.Label[Unit]) ?=>
                    val w : Int = this.range(Math.max(1, minW), Math.min(this.width - 2, maxW))
                    val h : Int = this.range(Math.max(1, minH), Math.min(this.height - 2, maxH))
                    val x : Int = this.range(1, (this.width - w) - 1)
                    val y : Int = this.range(1, (this.height - h) - 1)
                    if (!this.free(x, y, w, h)) {
                        scala.util.boundary.break()(using continue_N90679)
                    }
                    this.rooms_GDDungeonGenerator.add(Array[Int](x, y, w, h))

                    {
                        var row : Int = y
                        while (row < (y + h)) {

                            {
                                var col : Int = x
                                while (col < (x + w)) {
                                    this.tiles((row * this.width) + col) = this.rooms_GDDungeonGenerator.size()
                                    col += 1
                                }
                            }
                            row += 1
                        }
                    }
                }
                attempt += 1
            }
        }
        val size : Int = this.rooms_GDDungeonGenerator.size()
        if (size < 2) {
            return
        }

        {
            var i : Int = 1
            while (i < size) {
                this.join(i - 1, i, thickness)
                i += 1
            }
        }
        if (loop && (size > 2)) {
            this.join(size - 1, 0, thickness)
        }

        {
            var i : Int = 0
            while (i < extra) {
                val start : Int = this.random.nextInt(size)
                this.join(start, (start + this.range(1, size - 1)) % size, thickness)
                i += 1
            }
        }
    }

    private def join(from : Int, to : Int, thickness : Int) : Unit = {
        val a : Array[Int] = this.rooms_GDDungeonGenerator.get(from)
        val b : Array[Int] = this.rooms_GDDungeonGenerator.get(to)
        var x : Int = a(0) + (a(2) / 2)
        var y : Int = a(1) + (a(3) / 2)
        val targetX : Int = b(0) + (b(2) / 2)
        val targetY : Int = b(1) + (b(3) / 2)
        val horizontal : Boolean = this.random.nextBoolean()
        val size : Int = Math.max(1, Math.min(thickness, Math.min(this.width, this.height)))

        {
            while ((x != targetX) || (y != targetY)) {
                if ((x != targetX) && (horizontal || (y == targetY))) {
                    x += (if (x < targetX) 1 else -1)
                } else {
                    y += (if (y < targetY) 1 else -1)
                }

                {
                    var row : Int = Math.max(1, y - (size / 2))
                    while (row < Math.min(this.height - 1, y + ((size + 1) / 2))) {

                        {
                            var col : Int = Math.max(1, x - (size / 2))
                            while (col < Math.min(this.width - 1, x + ((size + 1) / 2))) {
                                val cell : Int = (row * this.width) + col
                                if (this.tiles(cell) == 0) {
                                    this.tiles(cell) = GDDungeonGenerator.CORRIDOR
                                }
                                col += 1
                            }
                        }
                        row += 1
                    }
                }
                this.steps += 1
            }
        }
    }

    /** A walker that cannot advance resumes at a random edge of its connected component. */
    def cave(fraction : Double, brush : Int, border : Int) : Unit = {
        val margin : Int = Math.max(1, border)
        if (margin > ((Math.min(this.width, this.height) - 1) / 2)) {
            return
        }
        val target : Int = Math.min((this.width - (2 * margin)) * (this.height - (2 * margin)), Math.round(Math.min(1, fraction) * this.tiles.length).toInt)
        val frontier : Array[Int] = new Array[Int](this.tiles.length)
        val queued : Array[Boolean] = new Array[Boolean](this.tiles.length)
        val center : Int = ((this.height / 2) * this.width) + (this.width / 2)
        var head : Int = center
        frontier(0) = head
        queued(head) = true
        var active : Int = 1
        var carved : Int = 0
        var retraced : Int = 0
        val directions : Array[Int] = Array[Int](1, -1, this.width, -this.width)
        val size : Int = Math.max(1, Math.min(brush, Math.min(this.width, this.height)))

        {
            while ((carved < target) && (active > 0)) {
                scala.util.boundary { (continue_N94800 : scala.util.boundary.Label[Unit]) ?=>
                    // at a queued edge to finish even at a requested density of 100%.
                    if (retraced >= (size * 4)) {
                        val index : Int = this.random.nextInt(active)
                        head = frontier(index)
                        frontier(index) = frontier({ active -= 1; active })
                        if (this.tiles(head) != 0) {
                            scala.util.boundary.break()(using continue_N94800)
                        }
                        this.restarts += 1
                    }
                    val previous : Int = carved
                    val x : Int = head % this.width
                    val y : Int = head / this.width

                    {
                        var row : Int = Math.max(margin, y - (size / 2))
                        while (row < Math.min(this.height - margin, y + ((size + 1) / 2))) {

                            {
                                var col : Int = Math.max(margin, x - (size / 2))
                                while (col < Math.min(this.width - margin, x + ((size + 1) / 2))) {
                                    scala.util.boundary { (continue_N95224 : scala.util.boundary.Label[Unit]) ?=>
                                        val cell : Int = (row * this.width) + col
                                        if (this.tiles(cell) != 0) {
                                            scala.util.boundary.break()(using continue_N95224)
                                        }
                                        this.tiles(cell) = GDDungeonGenerator.FLOOR
                                        carved += 1

                                        {
                                            val array_N95410 = directions
                                            var index_N95410 : Int = 0
                                            while (index_N95410 < array_N95410.length) {
                                                val delta : Int = array_N95410(index_N95410)
                                                index_N95410 += 1
                                                val next : Int = cell + delta
                                                val nx : Int = next % this.width
                                                val ny : Int = next / this.width
                                                if (((((!queued(next) && (this.tiles(next) == 0)) && (nx >= margin)) && (nx < (this.width - margin))) && (ny >= margin)) && (ny < (this.height - margin))) {
                                                    frontier({ val value_N95793 = active; active += 1; value_N95793 }) = next
                                                    queued(next) = true
                                                }
                                            }
                                        }
                                    }
                                    col += 1
                                }
                            }
                            row += 1
                        }
                    }
                    this.steps += 1
                    retraced = (if (previous == carved) retraced + 1 else 0)
                    val next : Int = head + directions(this.random.nextInt(4))
                    if (((((next % this.width) < margin) || ((next % this.width) >= (this.width - margin))) || ((next / this.width) < margin)) || ((next / this.width) >= (this.height - margin))) {
                        head = center
                        this.restarts += 1
                    } else {
                        head = next
                    }
                }
            }
        }
    }

    def neighbors(cell : Int) : Int = {
        var count : Int = 0

        {
            var dy : Int = -1
            while (dy <= 1) {

                {
                    var dx : Int = -1
                    while (dx <= 1) {
                        scala.util.boundary { (continue_N96905 : scala.util.boundary.Label[Unit]) ?=>
                            val x : Int = (cell % this.width) + dx
                            val y : Int = (cell / this.width) + dy
                            if ((((((dx == 0) && (dy == 0)) || (x < 0)) || (y < 0)) || (x >= this.width)) || (y >= this.height)) {
                                scala.util.boundary.break()(using continue_N96905)
                            }
                            val adjacent : Int = this.tiles((y * this.width) + x)
                            if (adjacent != 0) {
                                count += 1
                            }
                        }
                        dx += 1
                    }
                }
                dy += 1
            }
        }
        return count
    }

    def entrance(cell : Int) : Boolean = {
        return (this.tiles(cell) == GDDungeonGenerator.CORRIDOR) && ((((this.tiles(cell - 1) > 0) || (this.tiles(cell + 1) > 0)) || (this.tiles(cell - this.width) > 0)) || (this.tiles(cell + this.width) > 0))
    }

}

object GDDungeonGenerator {
    val CORRIDOR : Int = -1

    val FLOOR : Int = -2

    private val MAX_CELLS : Int = 65536

    private def enabled(value : String) : Boolean = {
        return ("yes".equalsIgnoreCase(value) || "true".equalsIgnoreCase(value)) || "1".equals(value)
    }

    def generate(call : GDInstruction, cave : Boolean, objects : HashMap[String, GDExtensionObjectList], images : HashMap[String, String]) : Boolean = {
        val tile : Int = call.n(1).toInt
        val width : Int = call.n(2).toInt
        val height : Int = call.n(3).toInt
        if (((((tile <= 0) || (width < 3)) || (height < 3)) || (width > (GDDungeonGenerator.MAX_CELLS / height))) || (tile > (Integer.MAX_VALUE / Math.max(width, height)))) {
            return false
        }
        val map : GDDungeonGenerator = new GDDungeonGenerator(width, height, call.state.instanceRandom)
        val layer : String = GDInstructionOperands.unquote(call.p((if (cave) 6 else 8)))
        val clear : Boolean = GDDungeonGenerator.enabled(call.p((if (cave) 11 else 19)))
        val floor : String = call.p(5)
        val wall : String = call.p((if (cave) 12 else 20))
        if (!objects.containsKey(floor) || (!cave && !objects.containsKey(call.p(6)))) {
            return false
        }
        if (cave) {
            map.cave(call.n(8), call.n(9).toInt, call.n(10).toInt)
        } else {
            map.rooms(call.n(7).toInt, call.n(9).toInt, call.n(10).toInt, call.n(11).toInt, call.n(12).toInt, call.n(15).toInt, call.n(17).toInt, GDDungeonGenerator.enabled(call.p(16)), call.n(18).toInt)
        }
        call.variables.set(call.scene, "__DungeonGenerator.StepsTaken", Integer.valueOf(map.steps))
        call.variables.set(call.scene, "__DungeonGenerator.WalkerRestarts", Integer.valueOf(map.restarts))
        val state : GDInstructionState = call.state
        if (state.dungeonLayers.add(layer)) {
            state.centerWorldView(layer, ((width * tile) - call.util.SceneWindowWidth()) / 2, ((height * tile) - call.util.SceneWindowHeight()) / 2)
            val preview : Double = call.numericVariable(call.scene, "ZoomTarget")
            if (preview > 0) {
                state.setCameraZoom(layer, preview)
            }
        }

        {
            var i : Int = 0
            while (i < map.rooms_GDDungeonGenerator.size()) {
                val bounds : Array[Int] = map.rooms_GDDungeonGenerator.get(i)
                val room : GDGameLayer = GDDungeonGenerator.place(state, objects.get(floor), images.get(floor), layer, tile * bounds(0), tile * bounds(1), tile * bounds(2), tile * bounds(3))
                state.variables.set(room.gdObject, "__DungeonGenerator.RoomID", Integer.valueOf(i + 1))
                state.variables.set(room.gdObject, "__DungeonGenerator.RoomWidth", Integer.valueOf(bounds(2)))
                state.variables.set(room.gdObject, "__DungeonGenerator.RoomHeight", Integer.valueOf(bounds(3)))
                state.variables.set(room.gdObject, "__DungeonGenerator.Visited", _root_.java.lang.Boolean.valueOf(true))
                i += 1
            }
        }

        {
            var cell : Int = 0
            while (cell < map.tiles.length) {
                scala.util.boundary { (continue_N100487 : scala.util.boundary.Label[Unit]) ?=>
                    val kind : Int = map.tiles(cell)
                    if (kind > 0) {
                        scala.util.boundary.break()(using continue_N100487)
                    }
                    var name : String = null
                    if (kind == GDDungeonGenerator.FLOOR) {
                        name = floor
                    } else if (kind == GDDungeonGenerator.CORRIDOR) {
                        name = call.p(6)
                    } else if (objects.containsKey(wall) && (map.neighbors(cell) != 0)) {
                        name = wall
                    } else if (!clear && objects.containsKey(call.p(4))) {
                        name = call.p(4)
                    } else {
                        scala.util.boundary.break()(using continue_N100487)
                    }
                    val item : GDGameLayer = GDDungeonGenerator.place(state, objects.get(name), images.get(name), layer, tile * (cell % width), tile * (cell / width), tile, tile)
                    if (kind == GDDungeonGenerator.CORRIDOR) {
                        state.variables.set(item.gdObject, "__DungeonGenerator.IsRoomEntrance", Integer.valueOf((if (map.entrance(cell)) 1 else 0)))
                    } else if ((kind == GDDungeonGenerator.FLOOR) && GDDungeonGenerator.enabled(call.p(13))) {
                        state.variables.set(item.gdObject, "__DungeonGenerator.Neighbors", Integer.valueOf(map.neighbors(cell)))
                    }
                }
                cell += 1
            }
        }
        return true
    }

    private def place(state : GDInstructionState, factory : GDExtensionObjectList, image : String, layer : String, x : Int, y : Int, width : Int, height : Int) : GDGameLayer = {
        val item : GDGameLayer = factory.createSized(state, x, y, layer, width, height, (if (image.isEmpty()) GDObject.NO_SHARED_FRAME else state.worldImage(image)))
        item.setTextGeometry(width, height)
        item.viewZoom = state.cameraZoom(layer)
        item.viewOriginX = state.cameraLeft(layer)
        item.viewOriginY = state.cameraTop(layer)
        return item
    }

}


