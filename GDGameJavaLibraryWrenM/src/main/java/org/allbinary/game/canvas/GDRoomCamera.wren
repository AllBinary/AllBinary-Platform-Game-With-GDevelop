// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// State for the RoomBasedCameraMovement extension in one scene. 
class GDRoomCamera is JObject {
  javaClassName { "org.allbinary.game.canvas.GDRoomCamera" }

  active { _active }
  active=(value) { _active = value }
  centerX { _centerX }
  centerX=(value) { _centerX = value }
  centerY { _centerY }
  centerY=(value) { _centerY = value }
  changed { _changed }
  changed=(value) { _changed = value }
  moving { _moving }
  moving=(value) { _moving = value }
  zooming { _zooming }
  zooming=(value) { _zooming = value }

  initZeroes_GDRoomCamera() {
    _active = null
    _centerX = 0.0
    _centerY = 0.0
    _changed = false
    _moving = false
    _zooming = false
  }
  initFields_GDRoomCamera() {
        _active = ArrayList.new()
        
        
        
        
        
  }

  construct new() {
    initZeroes_GDRoomCamera()
    super()
    initFields_GDRoomCamera()
  }
    

    reset() {
        _active.clear()
        _changed = false
        _moving = false
        _zooming = false
    }
    

    static target(position, start, size, view, margin) {
        if (((size + (2 * margin)) <= view)) {
            return (start + (size * 0.5))
        }
        return JR.dmax(((start - margin) + (view * 0.5)), JR.dmin(position, ((JR.i32(start + size) + margin) - (view * 0.5))))
    }
    

    follow(state, rooms, trigger, camera, speed, maxZoom, minZoom, margin, width, height) {
        _changed = false
        _moving = false
        _zooming = false
        var x = trigger.CenterX()
        var y = trigger.CenterY()
        for (layer in JR.iterable(rooms)) {
            var room = layer.gdObject
            if (((((layer.isDestroyed() || (x < room.X())) || (x >= JR.i32(room.X() + room.width))) || (y < room.Y())) || (y >= JR.i32(room.Y() + room.height)))) {
                continue
            }
            if (_active.isEmpty()) {
                _centerX = (state.cameraLeft(camera) + (width * 0.5))
                _centerY = (state.cameraTop(camera) + (height * 0.5))
            } else if ((_active.get(0) != layer)) {
                _changed = true
            }
            _active.clear()
            _active.add(layer)
            var goalX = GDRoomCamera.target(x, room.X(), room.width, width, margin)
            var goalY = GDRoomCamera.target(y, room.Y(), room.height, height, margin)
            var fit = JR.dmin((width / ((room.width + (2 * margin)))), (height / ((room.height + (2 * margin)))))
            var goalZoom = JR.dmax(minZoom, JR.dmin(((maxZoom > 0) ? maxZoom : 1), fit))
            var ratio = ((speed > 0) ? speed : 0.1)
            var zoom = state.cameraZoom(camera)
            var nextZoom = (((((zoom + (((goalZoom - zoom)) * ratio))) * 1000)).ceil / 1000)
            var nextX = (((((_centerX + (((goalX - _centerX)) * ratio))) * 100)).ceil / 100)
            var nextY = (((((_centerY + (((goalY - _centerY)) * ratio))) * 100)).ceil / 100)
            _moving = ((nextX != _centerX) || (nextY != _centerY))
            _zooming = (nextZoom != zoom)
            _centerX = nextX
            _centerY = nextY
            state.easeView(camera, (nextX - (width * 0.5)), (nextY - (height * 0.5)), nextZoom, 1)
            return
        }
    }
}

import "../../../../java/util/ArrayList" for ArrayList

