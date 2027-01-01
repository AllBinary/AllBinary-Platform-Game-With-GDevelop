/* Generated Code Do Not Modify */
package org.allbinary.game.layer


/** Clockwise phase follows the four edge durations, with a movable origin. */
final class GDRectanglePath private() {
    import _root_.org.allbinary.game.layer.GDRectanglePath.{EMPTY as _, *}
    def EMPTY : GDRectanglePath = _root_.org.allbinary.game.layer.GDRectanglePath.EMPTY

    private var left : Double = scala.compiletime.uninitialized

    private var right : Double = scala.compiletime.uninitialized

    private var top : Double = scala.compiletime.uninitialized

    private var bottom : Double = scala.compiletime.uninitialized

    private var horizontal : Double = scala.compiletime.uninitialized

    private var vertical : Double = scala.compiletime.uninitialized

    private var progress : Double = scala.compiletime.uninitialized

    private var easing : String = ""

    private var previousX : Int = scala.compiletime.uninitialized

    private var previousY : Int = scala.compiletime.uninitialized

    private var clockwise : Boolean = scala.compiletime.uninitialized

    def this(layer : GDGameLayer, width : Double, height : Double, horizontal : Double, vertical : Double, clockwise : Boolean, corner : String, easing : String) = {
        this()
        this.previousX = layer.getXP()
        this.previousY = layer.getYP()
        this.left = this.previousX - ((if (corner.contains("right")) width else 0))
        this.top = this.previousY - ((if (corner.startsWith("Bottom")) height else 0))
        this.right = this.left + width
        this.bottom = this.top + height
        this.horizontal = Math.max(0.001, horizontal)
        this.vertical = Math.max(0.001, vertical)
        this.clockwise = clockwise
        this.easing = easing
        this.corner(corner)
    }

    private def duration() : Double = {
        return 2 * (this.horizontal + this.vertical)
    }

    def nearestCorner(x : Double, y : Double) : Unit = {
        val rightSide : Boolean = Math.abs(this.right - x) < Math.abs(this.left - x)
        val bottomSide : Boolean = Math.abs(this.bottom - y) < Math.abs(this.top - y)
        if (bottomSide) {
            this.corner((if (rightSide) "Bottom-right corner" else "Bottom-left corner"))
        } else {
            this.corner((if (rightSide) "Top-right corner" else "Top-left corner"))
        }
    }

    def corner(corner : String) : Unit = {
        corner match {
            case "Top-right corner" => {
                this.progress = this.horizontal / this.duration()

            }
            case "Bottom-right corner" => {
                this.progress = 0.5

            }
            case "Bottom-left corner" => {
                this.progress = 0.5 + (this.horizontal / this.duration())

            }
            case _ => {
                this.progress = 0
            }
        }
    }

    private def edge() : Int = {
        val t : Double = this.progress * this.duration()
        if (t < this.horizontal) {
            return 0
        }
        if (t < (this.horizontal + this.vertical)) {
            return 1
        }
        if (t < ((2 * this.horizontal) + this.vertical)) {
            return 2
        }
        return 3
    }

    def matches(condition : String) : Boolean = {
        val edge : Int = this.edge()
        val moving : Int = (edge + ((if (this.clockwise) 0 else 2))) % 4
        condition match {
            case "IsMovingClockwise" => {
                return this.clockwise
            }
            case "IsMovingRight" => {
                return moving == 0
            }
            case "IsMovingDown" => {
                return moving == 1
            }
            case "IsMovingLeft" => {
                return moving == 2
            }
            case "IsMovingUp" => {
                return moving == 3
            }
            case "IsOnTop" => {
                return edge == 0
            }
            case "IsOnRight" => {
                return edge == 1
            }
            case "IsOnBottom" => {
                return edge == 2
            }
            case "IsOnLeft" => {
                return edge == 3
            }
            case _ => {
                throw new IllegalArgumentException(condition)
            }
        }
        throw new IllegalStateException()
    }

    def value(property : String) : Double = {
        property match {
            case "HorizontalEdgeDuration" => {
                return this.horizontal
            }
            case "VerticalEdgeDuration" => {
                return this.vertical
            }
            case "Left" => {
                return this.left
            }
            case "Right" => {
                return this.right
            }
            case "Top" => {
                return this.top
            }
            case "Bottom" => {
                return this.bottom
            }
            case "Width" => {
                return this.right - this.left
            }
            case "Height" => {
                return this.bottom - this.top
            }
            case "LoopDuration" => {
                return this.duration()
            }
            case "CurrentTime" => {
                return this.progress * this.duration()
            }
            case _ => {
                throw new IllegalArgumentException(property)
            }
        }
        throw new IllegalStateException()
    }

    def toggle() : Unit = {
        this.clockwise = !this.clockwise
    }

    def set(property : String, value : Double) : Unit = {
        property match {
            case "SetLeft" => {
                this.left = value

            }
            case "SetRight" => {
                this.right = value

            }
            case "SetTop" => {
                this.top = value

            }
            case "SetBottom" => {
                this.bottom = value

            }
            case "SetHorizontalEdgeDuration" => {
                this.horizontal = Math.max(0.001, value)

            }
            case "SetVerticalEdgeDuration" => {
                this.vertical = Math.max(0.001, value)

            }
            case _ => {
                throw new IllegalArgumentException(property)
            }
        }
    }

    private def ease(t : Double) : Double = {
        if ("easeInOutSine".equals(this.easing)) {
            return (1 - Math.cos(Math.PI * t)) * 0.5
        }
        if ("easeInOutBack".equals(this.easing)) {
            val s : Double = 1.70158 * 1.525
            val x : Double = (if (t < 0.5) 2 * t else (2 * t) - 2)
            return (if (t < 0.5) ((x * x) * (((s + 1) * x) - s)) / 2 else (((x * x) * (((s + 1) * x) + s)) + 2) / 2)
        }
        if ("easeInOutQuad".equals(this.easing)) {
            return (if (t < 0.5) (2 * t) * t else 1 - ((2 * (1 - t)) * (1 - t)))
        }
        return t
    }

    def step(layer : GDGameLayer, millis : Long) : Unit = {
        if (this eq GDRectanglePath.EMPTY) {
            return
        }
        val dx : Int = layer.getXP() - this.previousX
        val dy : Int = layer.getYP() - this.previousY
        this.left += dx
        this.right += dx
        this.top += dy
        this.bottom += dy
        val time : Double = this.duration() * this.progress
        val edge : Int = this.edge()
        var x : Double = this.left
        var y : Double = this.top
        val width : Double = this.right - this.left
        val height : Double = this.bottom - this.top
        edge match {
            case 0 => {
                x += width * this.ease(time / this.horizontal)

            }
            case 1 => {
                x = this.right
                y += height * this.ease((time - this.horizontal) / this.vertical)

            }
            case 2 => {
                y = this.bottom
                x = this.right - (width * this.ease(((time - this.horizontal) - this.vertical) / this.horizontal))

            }
            case 3 => {
                y = this.bottom - (height * this.ease(((time - (2 * this.horizontal)) - this.vertical) / this.vertical))

            }
            case _ => {
                throw new IllegalStateException()
            }
        }
        this.previousX = Math.round(x).toInt
        this.previousY = Math.round(y).toInt
        layer.gdObject.setX(this.previousX)
        layer.gdObject.setY(this.previousY)
        layer.updatePosition()
        this.progress += (((if (this.clockwise) 1 else -1)) * millis) / (1000 * this.duration())
        this.progress -= Math.floor(this.progress)
    }

}

object GDRectanglePath {
    val EMPTY : GDRectanglePath = new GDRectanglePath()

}


