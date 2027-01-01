# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/HashMap :as HashMap)
(import ../../../../java/util/Random :as Random)
(defn- GDObject/jstatic_NO_SHARED_FRAME [& args] (JR/call jfile "../../../../org/allbinary/game/layout/GDObject" "jstatic_NO_SHARED_FRAME" args))
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Math :as Math)
(defn- GDInstructionOperands/jm_unquote [& args] (JR/call jfile "./GDInstructionOperands" "jm_unquote" args))

# Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
# Java class GDDungeonGenerator
(var jproto nil)
(var jcell_CORRIDOR :jnone)
(var jstatic_CORRIDOR nil)
(var jsetstatic_CORRIDOR nil)
(var jcell_FLOOR :jnone)
(var jstatic_FLOOR nil)
(var jsetstatic_FLOOR nil)
(var jcell_MAX_CELLS :jnone)
(var jstatic_MAX_CELLS nil)
(var jsetstatic_MAX_CELLS nil)
(var jnew_3 nil)
(var jm_range nil)
(var jm_free nil)
(var jm_rooms nil)
(var jm_join nil)
(var jm_cave nil)
(var jm_neighbors nil)
(var jm_entrance nil)
(var jm_enabled nil)
(var jm_generate nil)
(var jm_place nil)

(set jstatic_CORRIDOR (fn jstatic_CORRIDOR []
  (when (= jcell_CORRIDOR :jnone) (set jcell_CORRIDOR (JR/i32 (- 1))))
  jcell_CORRIDOR))
(set jsetstatic_CORRIDOR (fn jsetstatic_CORRIDOR [value] (set jcell_CORRIDOR value)))

(set jstatic_FLOOR (fn jstatic_FLOOR []
  (when (= jcell_FLOOR :jnone) (set jcell_FLOOR (JR/i32 (- 2))))
  jcell_FLOOR))
(set jsetstatic_FLOOR (fn jsetstatic_FLOOR [value] (set jcell_FLOOR value)))

(set jstatic_MAX_CELLS (fn jstatic_MAX_CELLS []
  (when (= jcell_MAX_CELLS :jnone) (set jcell_MAX_CELLS 65536))
  jcell_MAX_CELLS))
(set jsetstatic_MAX_CELLS (fn jsetstatic_MAX_CELLS [value] (set jcell_MAX_CELLS value)))

    
(set jnew_3 (fn jnew_3 [_width _height _random]
    (var this (JR/constructorTable @{:jclass "GDDungeonGenerator" :jname "org.allbinary.game.canvas.GDDungeonGenerator" :f_random nil :f_width 0 :f_height 0 :f_tiles nil :f_rooms nil :f_steps 0 :f_restarts 0} jproto))
    
    
    
    
    (put this :f_rooms (ArrayList/jnew_0))
    
    
        (if (or (or (< _width 3) (< _height 3)) (> _width (JR/idiv (jstatic_MAX_CELLS) _height)))
            (do
            (error (JR/newException "IllegalArgumentException" "Invalid dungeon grid"))))
        (set (this :f_width) _width)
        (set (this :f_height) _height)
        (set (this :f_tiles) (JR/tagArray "I" (array/new-filled (JR/imul _width _height) 0)))
        (set (this :f_random) _random)
    this))
    
(set jm_range (fn jm_range [this _min _max]
        (JR/i32 (+ _min (JR/invoke (this :f_random) :jm_nextInt (max 1 (JR/i32 (+ (JR/i32 (- _max _min)) 1))))))))
    
(set jm_free (fn jm_free [this _x _y _w _h]
    (label jreturn
        (do
            (var _row (JR/i32 (- _y 1)))
            (while (<= (let [jv _row] jv) (JR/i32 (+ _y _h)))
                (do
            (do
                (var _col (JR/i32 (- _x 1)))
                (while (<= (let [jv _col] jv) (JR/i32 (+ _x _w)))
                    (do
                (if (not= ((this :f_tiles) (JR/i32 (+ (JR/imul _row (this :f_width)) _col))) 0)
                    (do
                    (return jreturn false))))
                    (do (set _col (JR/i32 (+ _col 1)))))))
                (do (set _row (JR/i32 (+ _row 1))))))
        (return jreturn true))))
    
(set jm_rooms (fn jm_rooms [this _count _minW _maxW _minH _maxH _attempts _thickness _loop _extra]
    (label jreturn
        (if (or (> _minW (JR/i32 (- (this :f_width) 2))) (> _minH (JR/i32 (- (this :f_height) 2))))
            (do
            (return jreturn)))
        (do
            (var _attempt 0)
            (while (and (< (let [jv _attempt] jv) _attempts) (< (JR/invoke (this :f_rooms) :jm_size) _count))
                (while true
            (var _w (JR/invoke this :jm_range (max 1 _minW) (min (JR/i32 (- (this :f_width) 2)) _maxW)))
            (var _h (JR/invoke this :jm_range (max 1 _minH) (min (JR/i32 (- (this :f_height) 2)) _maxH)))
            (var _x (JR/invoke this :jm_range 1 (JR/i32 (- (JR/i32 (- (this :f_width) _w)) 1))))
            (var _y (JR/invoke this :jm_range 1 (JR/i32 (- (JR/i32 (- (this :f_height) _h)) 1))))
            (if (not (JR/invoke this :jm_free _x _y _w _h))
                (do
                (break)))
            (JR/invoke (this :f_rooms) :jm_add @[_x _y _w _h])
            (do
                (var _row _y)
                (while (< (let [jv _row] jv) (JR/i32 (+ _y _h)))
                    (do
                (do
                    (var _col _x)
                    (while (< (let [jv _col] jv) (JR/i32 (+ _x _w)))
                        (do
                    (set ((this :f_tiles) (JR/i32 (+ (JR/imul _row (this :f_width)) _col))) (JR/invoke (this :f_rooms) :jm_size)))
                        (do (set _col (JR/i32 (+ _col 1)))))))
                    (do (set _row (JR/i32 (+ _row 1)))))) (break))
                (do (set _attempt (JR/i32 (+ _attempt 1))))))
        (var _size (JR/invoke (this :f_rooms) :jm_size))
        (if (< _size 2)
            (do
            (return jreturn)))
        (do
            (var _i 1)
            (while (< (let [jv _i] jv) _size)
                (do
            (JR/invoke this :jm_join (JR/i32 (- _i 1)) _i _thickness))
                (do (set _i (JR/i32 (+ _i 1))))))
        (if (and _loop (> _size 2))
            (do
            (JR/invoke this :jm_join (JR/i32 (- _size 1)) 0 _thickness)))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) _extra)
                (do
            (var _start (JR/invoke (this :f_random) :jm_nextInt _size))
            (JR/invoke this :jm_join _start (JR/irem (JR/i32 (+ _start (JR/invoke this :jm_range 1 (JR/i32 (- _size 1))))) _size) _thickness))
                (do (set _i (JR/i32 (+ _i 1)))))))))
    
(set jm_join (fn jm_join [this _from _to _thickness]
        (var _a (JR/invoke (this :f_rooms) :jm_get _from))
        (var _b (JR/invoke (this :f_rooms) :jm_get _to))
        (var _x (JR/i32 (+ (_a 0) (JR/idiv (_a 2) 2))))
        (var _y (JR/i32 (+ (_a 1) (JR/idiv (_a 3) 2))))
        (var _targetX (JR/i32 (+ (_b 0) (JR/idiv (_b 2) 2))))
        (var _targetY (JR/i32 (+ (_b 1) (JR/idiv (_b 3) 2))))
        (var _horizontal (JR/invoke (this :f_random) :jm_nextBoolean))
        (var _size (max 1 (min _thickness (min (this :f_width) (this :f_height)))))
        (do
            (while (or (not= _x _targetX) (not= _y _targetY))
                (do
            (if (and (not= _x _targetX) (or _horizontal (= _y _targetY)))
                (do
                (set _x (JR/i32 (+ _x (if (< _x _targetX) 1 (JR/i32 (- 1)))))))
                (do
                (set _y (JR/i32 (+ _y (if (< _y _targetY) 1 (JR/i32 (- 1))))))))
            (do
                (var _row (max 1 (JR/i32 (- _y (JR/idiv _size 2)))))
                (while (< (let [jv _row] jv) (min (JR/i32 (- (this :f_height) 1)) (JR/i32 (+ _y (JR/idiv (JR/i32 (+ _size 1)) 2)))))
                    (do
                (do
                    (var _col (max 1 (JR/i32 (- _x (JR/idiv _size 2)))))
                    (while (< (let [jv _col] jv) (min (JR/i32 (- (this :f_width) 1)) (JR/i32 (+ _x (JR/idiv (JR/i32 (+ _size 1)) 2)))))
                        (do
                    (var _cell (JR/i32 (+ (JR/imul _row (this :f_width)) _col)))
                    (if (= ((this :f_tiles) _cell) 0)
                        (do
                        (set ((this :f_tiles) _cell) (jstatic_CORRIDOR)))))
                        (do (set _col (JR/i32 (+ _col 1)))))))
                    (do (set _row (JR/i32 (+ _row 1))))))
            (set (this :f_steps) (JR/i32 (+ (this :f_steps) 1))))))))
    
(set jm_cave (fn jm_cave [this _fraction _brush _border]
    (label jreturn
        (var _margin (max 1 _border))
        (if (> _margin (JR/idiv (JR/i32 (- (min (this :f_width) (this :f_height)) 1)) 2))
            (do
            (return jreturn)))
        (var _target (min (JR/imul (JR/i32 (- (this :f_width) (JR/i32 (* 2 _margin)))) (JR/i32 (- (this :f_height) (JR/i32 (* 2 _margin))))) (JR/l2i (JR/javaRound (* (min 1 _fraction) (length (this :f_tiles))) false))))
        (var _frontier (JR/tagArray "I" (array/new-filled (length (this :f_tiles)) 0)))
        (var _queued (JR/tagArray "Z" (array/new-filled (length (this :f_tiles)) false)))
        (var _center (JR/i32 (+ (JR/imul (JR/idiv (this :f_height) 2) (this :f_width)) (JR/idiv (this :f_width) 2))))
        (var _head _center)
        (set (_frontier 0) _head)
        (set (_queued _head) true)
        (var _active 1)
        (var _carved 0)
        (var _retraced 0)
        (var _directions @[1 (JR/i32 (- 1)) (this :f_width) (JR/i32 (- (this :f_width)))])
        (var _size (max 1 (min _brush (min (this :f_width) (this :f_height)))))
        (do
            (while (and (< _carved _target) (> _active 0))
                (while true
            (if (>= _retraced (JR/i32 (* _size 4)))
                (do
                (var _index (JR/invoke (this :f_random) :jm_nextInt _active))
                (set _head (_frontier _index))
                (set (_frontier _index) (_frontier (let [jv (set _active (JR/i32 (- _active 1)))] jv)))
                (if (not= ((this :f_tiles) _head) 0)
                    (do
                    (break)))
                (set (this :f_restarts) (JR/i32 (+ (this :f_restarts) 1)))))
            (var _previous _carved)
            (var _x (JR/irem _head (this :f_width)))
            (var _y (JR/idiv _head (this :f_width)))
            (do
                (var _row (max _margin (JR/i32 (- _y (JR/idiv _size 2)))))
                (while (< (let [jv _row] jv) (min (JR/i32 (- (this :f_height) _margin)) (JR/i32 (+ _y (JR/idiv (JR/i32 (+ _size 1)) 2)))))
                    (do
                (do
                    (var _col (max _margin (JR/i32 (- _x (JR/idiv _size 2)))))
                    (while (< (let [jv _col] jv) (min (JR/i32 (- (this :f_width) _margin)) (JR/i32 (+ _x (JR/idiv (JR/i32 (+ _size 1)) 2)))))
                        (while true
                    (var _cell (JR/i32 (+ (JR/imul _row (this :f_width)) _col)))
                    (if (not= ((this :f_tiles) _cell) 0)
                        (do
                        (break)))
                    (set ((this :f_tiles) _cell) (jstatic_FLOOR))
                    (set _carved (JR/i32 (+ _carved 1)))
                    (do (def jeach (JR/iterableValues _directions)) (var jindex 0)
                        (while (< jindex (length jeach)) (var _delta (jeach jindex)) (++ jindex)
                            (do
                        (var _next (JR/i32 (+ _cell _delta)))
                        (var _nx (JR/irem _next (this :f_width)))
                        (var _ny (JR/idiv _next (this :f_width)))
                        (if (and (and (and (and (and (not (_queued _next)) (= ((this :f_tiles) _next) 0)) (>= _nx _margin)) (< _nx (JR/i32 (- (this :f_width) _margin)))) (>= _ny _margin)) (< _ny (JR/i32 (- (this :f_height) _margin))))
                            (do
                            (set (_frontier (do (def jold _active) (set _active (JR/i32 (+ _active 1))) jold)) _next)
                            (set (_queued _next) true)))))) (break))
                        (do (set _col (JR/i32 (+ _col 1)))))))
                    (do (set _row (JR/i32 (+ _row 1))))))
            (set (this :f_steps) (JR/i32 (+ (this :f_steps) 1)))
            (set _retraced (if (= _previous _carved) (JR/i32 (+ _retraced 1)) 0))
            (var _next (JR/i32 (+ _head (_directions (JR/invoke (this :f_random) :jm_nextInt 4)))))
            (if (or (or (or (< (JR/irem _next (this :f_width)) _margin) (>= (JR/irem _next (this :f_width)) (JR/i32 (- (this :f_width) _margin)))) (< (JR/idiv _next (this :f_width)) _margin)) (>= (JR/idiv _next (this :f_width)) (JR/i32 (- (this :f_height) _margin))))
                (do
                (set _head _center)
                (set (this :f_restarts) (JR/i32 (+ (this :f_restarts) 1))))
                (do
                (set _head _next))) (break)))))))
    
(set jm_neighbors (fn jm_neighbors [this _cell]
        (var _count 0)
        (do
            (var _dy (JR/i32 (- 1)))
            (while (<= (let [jv _dy] jv) 1)
                (do
            (do
                (var _dx (JR/i32 (- 1)))
                (while (<= (let [jv _dx] jv) 1)
                    (while true
                (var _x (JR/i32 (+ (JR/irem _cell (this :f_width)) _dx)))
                (var _y (JR/i32 (+ (JR/idiv _cell (this :f_width)) _dy)))
                (if (or (or (or (or (and (= _dx 0) (= _dy 0)) (< _x 0)) (< _y 0)) (>= _x (this :f_width))) (>= _y (this :f_height)))
                    (do
                    (break)))
                (var _adjacent ((this :f_tiles) (JR/i32 (+ (JR/imul _y (this :f_width)) _x))))
                (if (not= _adjacent 0)
                    (do
                    (set _count (JR/i32 (+ _count 1))))) (break))
                    (do (set _dx (JR/i32 (+ _dx 1)))))))
                (do (set _dy (JR/i32 (+ _dy 1))))))
        _count))
    
(set jm_entrance (fn jm_entrance [this _cell]
        (and (= ((this :f_tiles) _cell) (jstatic_CORRIDOR)) (or (or (or (> ((this :f_tiles) (JR/i32 (- _cell 1))) 0) (> ((this :f_tiles) (JR/i32 (+ _cell 1))) 0)) (> ((this :f_tiles) (JR/i32 (- _cell (this :f_width)))) 0)) (> ((this :f_tiles) (JR/i32 (+ _cell (this :f_width)))) 0)))))
    
(set jm_enabled (fn jm_enabled [_value]
        (or (or (JR/equalsIgnoreCase "yes" _value) (JR/equalsIgnoreCase "true" _value)) (= "1" _value))))
    
(set jm_generate (fn jm_generate [_call _cave _objects _images]
    (label jreturn
        (var _tile (JR/d2i (JR/invoke _call :jm_n 1)))
        (var _width (JR/d2i (JR/invoke _call :jm_n 2)))
        (var _height (JR/d2i (JR/invoke _call :jm_n 3)))
        (if (or (or (or (or (<= _tile 0) (< _width 3)) (< _height 3)) (> _width (JR/idiv (jstatic_MAX_CELLS) _height))) (> _tile (JR/idiv (Integer/jstatic_MAX_VALUE) (max _width _height))))
            (do
            (return jreturn false)))
        (var _map (jnew_3 _width _height ((_call :f_state) :f_instanceRandom)))
        (var _layer (GDInstructionOperands/jm_unquote (JR/invoke _call :jm_p (if _cave 6 8))))
        (var _clear (jm_enabled (JR/invoke _call :jm_p (if _cave 11 19))))
        (var _floor (JR/invoke _call :jm_p 5))
        (var _wall (JR/invoke _call :jm_p (if _cave 12 20)))
        (if (or (not (JR/invoke _objects :jm_containsKey _floor)) (and (not _cave) (not (JR/invoke _objects :jm_containsKey (JR/invoke _call :jm_p 6)))))
            (do
            (return jreturn false)))
        (if _cave
            (do
            (JR/invoke _map :jm_cave (JR/invoke _call :jm_n 8) (JR/d2i (JR/invoke _call :jm_n 9)) (JR/d2i (JR/invoke _call :jm_n 10))))
            (do
            (JR/invoke _map :jm_rooms (JR/d2i (JR/invoke _call :jm_n 7)) (JR/d2i (JR/invoke _call :jm_n 9)) (JR/d2i (JR/invoke _call :jm_n 10)) (JR/d2i (JR/invoke _call :jm_n 11)) (JR/d2i (JR/invoke _call :jm_n 12)) (JR/d2i (JR/invoke _call :jm_n 15)) (JR/d2i (JR/invoke _call :jm_n 17)) (jm_enabled (JR/invoke _call :jm_p 16)) (JR/d2i (JR/invoke _call :jm_n 18)))))
        (JR/invoke (_call :f_variables) :jm_set (_call :f_scene) "__DungeonGenerator.StepsTaken" (_map :f_steps))
        (JR/invoke (_call :f_variables) :jm_set (_call :f_scene) "__DungeonGenerator.WalkerRestarts" (_map :f_restarts))
        (var _state (_call :f_state))
        (if (JR/invoke (_state :f_dungeonLayers) :jm_add _layer)
            (do
            (JR/invoke _state :jm_centerWorldView _layer (JR/idiv (JR/i32 (- (JR/imul _width _tile) (JR/invoke (_call :f_util) :jm_SceneWindowWidth))) 2) (JR/idiv (JR/i32 (- (JR/imul _height _tile) (JR/invoke (_call :f_util) :jm_SceneWindowHeight))) 2))
            (var _preview (JR/invoke _call :jm_numericVariable (_call :f_scene) "ZoomTarget"))
            (if (> _preview 0)
                (do
                (JR/invoke _state :jm_setCameraZoom _layer _preview)))))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke (_map :f_rooms) :jm_size))
                (do
            (var _bounds (JR/invoke (_map :f_rooms) :jm_get _i))
            (var _room (jm_place _state (JR/invoke _objects :jm_get _floor) (JR/invoke _images :jm_get _floor) _layer (JR/imul _tile (_bounds 0)) (JR/imul _tile (_bounds 1)) (JR/imul _tile (_bounds 2)) (JR/imul _tile (_bounds 3))))
            (JR/invoke (_state :f_variables) :jm_set (_room :f_gdObject) "__DungeonGenerator.RoomID" (JR/i32 (+ _i 1)))
            (JR/invoke (_state :f_variables) :jm_set (_room :f_gdObject) "__DungeonGenerator.RoomWidth" (_bounds 2))
            (JR/invoke (_state :f_variables) :jm_set (_room :f_gdObject) "__DungeonGenerator.RoomHeight" (_bounds 3))
            (JR/invoke (_state :f_variables) :jm_set (_room :f_gdObject) "__DungeonGenerator.Visited" true))
                (do (set _i (JR/i32 (+ _i 1))))))
        (do
            (var _cell 0)
            (while (< (let [jv _cell] jv) (length (_map :f_tiles)))
                (while true
            (var _kind ((_map :f_tiles) _cell))
            (if (> _kind 0)
                (do
                (break)))
            (var _name nil)
            (if (= _kind (jstatic_FLOOR))
                (do
                (set _name _floor))
                (if (= _kind (jstatic_CORRIDOR))
                (do
                (set _name (JR/invoke _call :jm_p 6)))
                (if (and (JR/invoke _objects :jm_containsKey _wall) (not= (JR/invoke _map :jm_neighbors _cell) 0))
                (do
                (set _name _wall))
                (if (and (not _clear) (JR/invoke _objects :jm_containsKey (JR/invoke _call :jm_p 4)))
                (do
                (set _name (JR/invoke _call :jm_p 4)))
                (do
                (break))))))
            (var _item (jm_place _state (JR/invoke _objects :jm_get _name) (JR/invoke _images :jm_get _name) _layer (JR/imul _tile (JR/irem _cell _width)) (JR/imul _tile (JR/idiv _cell _width)) _tile _tile))
            (if (= _kind (jstatic_CORRIDOR))
                (do
                (JR/invoke (_state :f_variables) :jm_set (_item :f_gdObject) "__DungeonGenerator.IsRoomEntrance" (if (JR/invoke _map :jm_entrance _cell) 1 0)))
                (if (and (= _kind (jstatic_FLOOR)) (jm_enabled (JR/invoke _call :jm_p 13)))
                (do
                (JR/invoke (_state :f_variables) :jm_set (_item :f_gdObject) "__DungeonGenerator.Neighbors" (JR/invoke _map :jm_neighbors _cell))))) (break))
                (do (set _cell (JR/i32 (+ _cell 1))))))
        (return jreturn true))))
    
(set jm_place (fn jm_place [_state _factory _image _layer _x _y _width _height]
        (var _item (JR/invoke _factory :jm_createSized _state _x _y _layer _width _height (if (= _image "") (GDObject/jstatic_NO_SHARED_FRAME) (JR/invoke _state :jm_worldImage _image))))
        (JR/invoke _item :jm_setTextGeometry _width _height)
        (set (_item :f_viewZoom) (JR/invoke _state :jm_cameraZoom _layer))
        (set (_item :f_viewOriginX) (JR/invoke _state :jm_cameraLeft _layer))
        (set (_item :f_viewOriginY) (JR/invoke _state :jm_cameraTop _layer))
        _item))

(set jproto @{:java-type "GDDungeonGenerator" :java-interfaces [] :jm_range jm_range :jm_range_2 jm_range :jm_free jm_free :jm_free_4 jm_free :jm_rooms jm_rooms :jm_rooms_9 jm_rooms :jm_join jm_join :jm_join_3 jm_join :jm_cave jm_cave :jm_cave_3 jm_cave :jm_neighbors jm_neighbors :jm_neighbors_1 jm_neighbors :jm_entrance jm_entrance :jm_entrance_1 jm_entrance})


