
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject
import org.allbinary.game.layer.GDWorldImage
import java.util.HashMap
import java.util.Random

open class GDDungeonGenerator : java.lang.Object {
    companion object {
        @JvmField val CORRIDOR: Int = -1

        @JvmField val FLOOR: Int = -2

        private val MAX_CELLS: Int = 65536

        private fun enabled(value: String?): Boolean {
            return "yes".equals(value, ignoreCase = true) || "true".equals(value, ignoreCase = true) || "1".equals(value)
        }

        fun generate(call: GDInstruction?, cave: Boolean, objects: HashMap<String?, GDExtensionObjectList?>?, images: HashMap<String?, String?>?): Boolean {
            val tile: Int = call!!.n(1).toInt()
            val width: Int = call!!.n(2).toInt()
            val height: Int = call!!.n(3).toInt()
            if (tile <= 0 || width < 3 || height < 3 || width > GDDungeonGenerator.MAX_CELLS / height || tile > java.lang.Integer.MAX_VALUE / Math.max(width, height)) {
                return false
            }
            val map: GDDungeonGenerator = GDDungeonGenerator(width, height, call!!.state!!.instanceRandom)
            val layer: String? = GDInstructionOperands.unquote(call!!.p(if (cave) 6 else 8))
            val clear: Boolean = GDDungeonGenerator.enabled(call!!.p(if (cave) 11 else 19))
            val floor: String? = call!!.p(5)
            val wall: String? = call!!.p(if (cave) 12 else 20)
            if (!objects!!.containsKey(floor) || !cave && !objects!!.containsKey(call!!.p(6))) {
                return false
            }
            if (cave) {
                map.cave(call!!.n(8), call!!.n(9).toInt(), call!!.n(10).toInt())
            } else {
                map.rooms(call!!.n(7).toInt(), call!!.n(9).toInt(), call!!.n(10).toInt(), call!!.n(11).toInt(), call!!.n(12).toInt(), call!!.n(15).toInt(), call!!.n(17).toInt(), GDDungeonGenerator.enabled(call!!.p(16)), call!!.n(18).toInt())
            }
            call!!.variables!!.set(call!!.scene, "__DungeonGenerator.StepsTaken", map.steps)
            call!!.variables!!.set(call!!.scene, "__DungeonGenerator.WalkerRestarts", map.restarts)
            val state: GDInstructionState? = call!!.state
            if (state!!.dungeonLayers.add(layer)) {
                state!!.centerWorldView(layer, (width * tile - call!!.util!!.SceneWindowWidth()) / 2, (height * tile - call!!.util!!.SceneWindowHeight()) / 2)
                val preview: Double = call!!.numericVariable(call!!.scene, "ZoomTarget")
                if (preview > 0.0) {
                    state!!.setCameraZoom(layer, preview)
                }
            }
            var i: Int = 0
            while (i < map.rooms.size) {
                val bounds: IntArray? = map.rooms.get(i)
                val room: GDGameLayer? = GDDungeonGenerator.place(state, objects!!.get(floor), images!!.get(floor), layer, tile * bounds!![0], tile * bounds!![1], tile * bounds!![2], tile * bounds!![3])
                state!!.variables.set(room!!.gdObject, "__DungeonGenerator.RoomID", i + 1)
                state!!.variables.set(room!!.gdObject, "__DungeonGenerator.RoomWidth", bounds!![2])
                state!!.variables.set(room!!.gdObject, "__DungeonGenerator.RoomHeight", bounds!![3])
                state!!.variables.set(room!!.gdObject, "__DungeonGenerator.Visited", true)
                i++
            }
            var cell: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    cell++
                }
                if (!(cell < map.tiles!!.size)) {
                    break
                }
                val kind: Int = map.tiles!![cell]
                if (kind > 0) {
                    continue
                }
                var name: String? = null
                if (kind == GDDungeonGenerator.FLOOR) {
                    name = floor
                } else if (kind == GDDungeonGenerator.CORRIDOR) {
                    name = call!!.p(6)
                } else if (objects!!.containsKey(wall) && map.neighbors(cell) != 0) {
                    name = wall
                } else if (!clear && objects!!.containsKey(call!!.p(4))) {
                    name = call!!.p(4)
                } else {
                    continue
                }
                val item: GDGameLayer? = GDDungeonGenerator.place(state, objects!!.get(name), images!!.get(name), layer, tile * (cell % width), tile * (cell / width), tile, tile)
                if (kind == GDDungeonGenerator.CORRIDOR) {
                    state!!.variables.set(item!!.gdObject, "__DungeonGenerator.IsRoomEntrance", if (map.entrance(cell)) 1 else 0)
                } else if (kind == GDDungeonGenerator.FLOOR && GDDungeonGenerator.enabled(call!!.p(13))) {
                    state!!.variables.set(item!!.gdObject, "__DungeonGenerator.Neighbors", map.neighbors(cell))
                }
            }
            return true
        }

        private fun place(state: GDInstructionState?, factory: GDExtensionObjectList?, image: String?, layer: String?, x: Int, y: Int, width: Int, height: Int): GDGameLayer? {
            val item: GDGameLayer? = factory!!.createSized(state, x, y, layer, width, height, if (image!!.isEmpty()) GDObject.NO_SHARED_FRAME else state!!.worldImage(image))
            item!!.setTextGeometry(width, height)
            item!!.viewZoom = state!!.cameraZoom(layer)
            item!!.viewOriginX = state!!.cameraLeft(layer)
            item!!.viewOriginY = state!!.cameraTop(layer)
            return item
        }

    }

    private var random: Random? = null

    @JvmField var width: Int = 0

    @JvmField var height: Int = 0

    @JvmField var tiles: IntArray? = null

    @JvmField val rooms: ArrayList<IntArray?> = ArrayList<IntArray?>()

    @JvmField var steps: Int = 0

    @JvmField var restarts: Int = 0

    constructor(width: Int, height: Int, random: Random?) : super() {
        if (width < 3 || height < 3 || width > GDDungeonGenerator.MAX_CELLS / height) {
            throw IllegalArgumentException("Invalid dungeon grid")
        }
        this.width = width
        this.height = height
        this.tiles = IntArray(width * height)
        this.random = random
    }

    private fun range(min: Int, max: Int): Int {
        return min + this.random!!.nextInt(Math.max(1, max - min + 1))
    }

    private fun free(x: Int, y: Int, w: Int, h: Int): Boolean {
        var row: Int = y - 1
        while (row <= y + h) {
            var col: Int = x - 1
            while (col <= x + w) {
                if (this.tiles!![row * this.width + col] != 0) {
                    return false
                }
                col++
            }
            row++
        }
        return true
    }

    open fun rooms(count: Int, minW: Int, maxW: Int, minH: Int, maxH: Int, attempts: Int, thickness: Int, loop: Boolean, extra: Int) {
        if (minW > this.width - 2 || minH > this.height - 2) {
            return
        }
        var attempt: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                attempt++
            }
            if (!(attempt < attempts && this.rooms.size < count)) {
                break
            }
            val w: Int = this.range(Math.max(1, minW), Math.min(this.width - 2, maxW))
            val h: Int = this.range(Math.max(1, minH), Math.min(this.height - 2, maxH))
            val x: Int = this.range(1, this.width - w - 1)
            val y: Int = this.range(1, this.height - h - 1)
            if (!this.free(x, y, w, h)) {
                continue
            }
            this.rooms.add(intArrayOf(x, y, w, h))
            var row: Int = y
            while (row < y + h) {
                var col: Int = x
                while (col < x + w) {
                    this.tiles!![row * this.width + col] = this.rooms.size
                    col++
                }
                row++
            }
        }
        val size: Int = this.rooms.size
        if (size < 2) {
            return
        }
        var i: Int = 1
        while (i < size) {
            this.join(i - 1, i, thickness)
            i++
        }
        if (loop && size > 2) {
            this.join(size - 1, 0, thickness)
        }
        var i_1: Int = 0
        while (i_1 < extra) {
            val start: Int = this.random!!.nextInt(size)
            this.join(start, (start + this.range(1, size - 1)) % size, thickness)
            i_1++
        }
    }

    private fun join(from: Int, to: Int, thickness: Int) {
        val a: IntArray? = this.rooms.get(from)
        val b: IntArray? = this.rooms.get(to)
        var x: Int = a!![0] + a!![2] / 2
        var y: Int = a!![1] + a!![3] / 2
        val targetX: Int = b!![0] + b!![2] / 2
        val targetY: Int = b!![1] + b!![3] / 2
        val horizontal: Boolean = this.random!!.nextBoolean()
        val size: Int = Math.max(1, Math.min(thickness, Math.min(this.width, this.height)))
        while (x != targetX || y != targetY) {
            if (x != targetX && (horizontal || y == targetY)) {
                x += if (x < targetX) 1 else -1
            } else {
                y += if (y < targetY) 1 else -1
            }
            var row: Int = Math.max(1, y - size / 2)
            while (row < Math.min(this.height - 1, y + (size + 1) / 2)) {
                var col: Int = Math.max(1, x - size / 2)
                while (col < Math.min(this.width - 1, x + (size + 1) / 2)) {
                    val cell: Int = row * this.width + col
                    if (this.tiles!![cell] == 0) {
                        this.tiles!![cell] = GDDungeonGenerator.CORRIDOR
                    }
                    col++
                }
                row++
            }
            this.steps++
        }
    }

    open fun cave(fraction: Double, brush: Int, border: Int) {
        val margin: Int = Math.max(1, border)
        if (margin > (Math.min(this.width, this.height) - 1) / 2) {
            return
        }
        val target: Int = Math.min((this.width - 2 * margin) * (this.height - 2 * margin), Math.round(Math.min(1.0, fraction) * this.tiles!!.size.toDouble()).toInt())
        val frontier: IntArray = IntArray(this.tiles!!.size)
        val queued: BooleanArray = BooleanArray(this.tiles!!.size)
        val center: Int = this.height / 2 * this.width + this.width / 2
        var head: Int = center
        frontier[0] = head
        queued[head] = true
        var active: Int = 1
        var carved: Int = 0
        var retraced: Int = 0
        val directions: IntArray = intArrayOf(1, -1, this.width, -this.width)
        val size: Int = Math.max(1, Math.min(brush, Math.min(this.width, this.height)))
        while (carved < target && active > 0) {
            if (retraced >= size * 4) {
                val index: Int = this.random!!.nextInt(active)
                head = frontier[index]
                frontier[index] = frontier[--active]
                if (this.tiles!![head] != 0) {
                    continue
                }
                this.restarts++
            }
            val previous: Int = carved
            val x: Int = head % this.width
            val y: Int = head / this.width
            var row: Int = Math.max(margin, y - size / 2)
            while (row < Math.min(this.height - margin, y + (size + 1) / 2)) {
                var col: Int = Math.max(margin, x - size / 2)
                var first = true
                while (true) {
                    if (first) {
                        first = false
                    } else {
                        col++
                    }
                    if (!(col < Math.min(this.width - margin, x + (size + 1) / 2))) {
                        break
                    }
                    val cell: Int = row * this.width + col
                    if (this.tiles!![cell] != 0) {
                        continue
                    }
                    this.tiles!![cell] = GDDungeonGenerator.FLOOR
                    carved++
                    for (delta in directions) {
                        val next: Int = cell + delta
                        val nx: Int = next % this.width
                        val ny: Int = next / this.width
                        if (!queued[next] && this.tiles!![next] == 0 && nx >= margin && nx < this.width - margin && ny >= margin && ny < this.height - margin) {
                            frontier[active++] = next
                            queued[next] = true
                        }
                    }
                }
                row++
            }
            this.steps++
            retraced = if (previous == carved) retraced + 1 else 0
            val next_1: Int = head + directions[this.random!!.nextInt(4)]
            if (next_1 % this.width < margin || next_1 % this.width >= this.width - margin || next_1 / this.width < margin || next_1 / this.width >= this.height - margin) {
                head = center
                this.restarts++
            } else {
                head = next_1
            }
        }
    }

    open fun neighbors(cell: Int): Int {
        var count: Int = 0
        var dy: Int = -1
        while (dy <= 1) {
            var dx: Int = -1
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    dx++
                }
                if (!(dx <= 1)) {
                    break
                }
                val x: Int = cell % this.width + dx
                val y: Int = cell / this.width + dy
                if (dx == 0 && dy == 0 || x < 0 || y < 0 || x >= this.width || y >= this.height) {
                    continue
                }
                val adjacent: Int = this.tiles!![y * this.width + x]
                if (adjacent != 0) {
                    count++
                }
            }
            dy++
        }
        return count
    }

    open fun entrance(cell: Int): Boolean {
        return this.tiles!![cell] == GDDungeonGenerator.CORRIDOR && (this.tiles!![cell - 1] > 0 || this.tiles!![cell + 1] > 0 || this.tiles!![cell - this.width] > 0 || this.tiles!![cell + this.width] > 0)
    }

}


