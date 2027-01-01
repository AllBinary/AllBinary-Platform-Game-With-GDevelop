# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/Arrays :as Arrays)
(import ../../../../java/lang/System :as System)
(import ../../../../java/lang/Integer :as Integer)
(defn- GDWorldImage/jm_load [& args] (JR/call jfile "./GDWorldImage" "jm_load" args))

# One editable square-tile layer, with shared visual and platform state. 
# Java class GDMutableGrid
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_0 nil)
(var jnew_7 nil)
(var jm_copyCell nil)
(var jm_rebuild nil)
(var jm_at nil)
(var jm_id nil)
(var jm_set nil)
(var jm_snap nil)

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_0)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDMutableGrid" :jname "org.allbinary.game.layer.GDMutableGrid" :f_columns 0 :f_rows 0 :f_size 0 :f_stride 0 :f_ids nil :f_source nil :f_picture nil :f_solid nil :f_bounds nil} jproto))
    
    
    
    
    (put this :f_ids (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_source (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_picture (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_solid (JR/tagArray "Z" (array/new-filled 0 false)))
    (put this :f_bounds (JR/tagArray "I" (array/new-filled 0 0)))
    this))
    
(set jnew_7 (fn jnew_7 [_map _resource _columns _rows _size _cells _collision]
    (var this (JR/constructorTable @{:jclass "GDMutableGrid" :jname "org.allbinary.game.layer.GDMutableGrid" :f_columns 0 :f_rows 0 :f_size 0 :f_stride 0 :f_ids nil :f_source nil :f_picture nil :f_solid nil :f_bounds nil} jproto))
    
    
    
    
    (put this :f_ids (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_source (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_picture (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_solid (JR/tagArray "Z" (array/new-filled 0 false)))
    (put this :f_bounds (JR/tagArray "I" (array/new-filled 0 0)))
        (set (this :f_columns) _columns)
        (set (this :f_rows) _rows)
        (set (this :f_size) _size)
        (var _image (GDWorldImage/jm_load _resource))
        (set (this :f_stride) (JR/invoke _image :jm_getWidth))
        (set (this :f_source) (JR/tagArray "I" (array/new-filled (JR/imul (this :f_stride) (JR/invoke _image :jm_getHeight)) 0)))
        (JR/invoke _image :jm_getRGB (this :f_source) 0 (this :f_stride) 0 0 (this :f_stride) (JR/invoke _image :jm_getHeight))
        (set (this :f_solid) (JR/tagArray "Z" (array/new-filled (JR/imul (JR/idiv (this :f_stride) _size) (JR/idiv (JR/invoke _image :jm_getHeight) _size)) false)))
        (do (def jeach (JR/iterableValues (JR/split _collision ","))) (var jindex 0)
            (while (< jindex (length jeach)) (var _token (jeach jindex)) (++ jindex)
                (do
            (if (not (= (JR/trim _token) ""))
                (do
                (set ((this :f_solid) (Integer/jm_parseInt (JR/trim _token))) true))))))
        (set (this :f_picture) (JR/tagArray "I" (array/new-filled (JR/imul (JR/imul (JR/imul _columns _rows) _size) _size) 0)))
        (var _tokens (JR/split _cells ","))
        (if (not= (length _tokens) (JR/imul _columns _rows))
            (do
            (error (JR/newException "IllegalArgumentException" "Bad grid length"))))
        (set (this :f_ids) (JR/tagArray "I" (array/new-filled (length _tokens) 0)))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (length (this :f_ids)))
                (do
            (set ((this :f_ids) _i) (Integer/jm_parseInt (_tokens _i)))
            (JR/invoke this :jm_copyCell _i))
                (do (set _i (JR/i32 (+ _i 1))))))
        (JR/invoke this :jm_rebuild _map)
    this))
    
(set jm_copyCell (fn jm_copyCell [this _at]
        (var _id ((this :f_ids) _at))
        (var _across (JR/idiv (this :f_stride) (this :f_size)))
        (var _from (JR/imul (JR/i32 (+ (JR/imul (JR/idiv _id _across) (this :f_stride)) (JR/irem _id _across))) (this :f_size)))
        (var _width (JR/imul (this :f_columns) (this :f_size)))
        (var _to (JR/imul (JR/i32 (+ (JR/imul (JR/idiv _at (this :f_columns)) _width) (JR/irem _at (this :f_columns)))) (this :f_size)))
        (do
            (var _y 0)
            (while (< (let [jv _y] jv) (this :f_size))
                (do
            (if (< _id 0)
                (do
                (Arrays/jm_fill (this :f_picture) (JR/i32 (+ _to (JR/imul _y _width))) (JR/i32 (+ (JR/i32 (+ _to (JR/imul _y _width))) (this :f_size))) 0))
                (do
                (JR/arraycopy (this :f_source) (JR/i32 (+ _from (JR/imul _y (this :f_stride)))) (this :f_picture) (JR/i32 (+ _to (JR/imul _y _width))) (this :f_size)))))
                (do (set _y (JR/i32 (+ _y 1))))))))
    
(set jm_rebuild (fn jm_rebuild [this _map]
        (JR/invoke ((_map :f_worldImage) 0) :jm_setFrame (this :f_picture))
        (var _rectangles (JR/tagArray "I" (array/new-filled (JR/i32 (* (length (this :f_ids)) 4)) 0)))
        (var _used 0)
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (length (this :f_ids)))
                (while true
            (var _id ((this :f_ids) _i))
            (if (or (< _id 0) (not ((this :f_solid) _id)))
                (do
                (break)))
            (var _x (JR/irem _i (this :f_columns)))
            (var _y (JR/idiv _i (this :f_columns)))
            (var _left (JR/idiv (JR/imul _x ((_map :f_gdObject) :f_width)) (this :f_columns)))
            (var _top (JR/idiv (JR/imul _y ((_map :f_gdObject) :f_height)) (this :f_rows)))
            (set (_rectangles (do (def jold _used) (set _used (JR/i32 (+ _used 1))) jold)) _left)
            (set (_rectangles (do (def jold _used) (set _used (JR/i32 (+ _used 1))) jold)) _top)
            (set (_rectangles (do (def jold _used) (set _used (JR/i32 (+ _used 1))) jold)) (JR/i32 (- (JR/idiv (JR/imul (JR/i32 (+ _x 1)) ((_map :f_gdObject) :f_width)) (this :f_columns)) _left)))
            (set (_rectangles (do (def jold _used) (set _used (JR/i32 (+ _used 1))) jold)) (JR/i32 (- (JR/idiv (JR/imul (JR/i32 (+ _y 1)) ((_map :f_gdObject) :f_height)) (this :f_rows)) _top))) (break))
                (do (set _i (JR/i32 (+ _i 1))))))
        (set (this :f_bounds) (Arrays/jm_copyOf _rectangles _used))
        (set (_map :f_tileSurfaces) (Arrays/jm_copyOf (this :f_bounds) (length (this :f_bounds))))
        (do
            (var _r 0)
            (while (< (let [jv _r] jv) _used)
                (do
            (set ((_map :f_tileSurfaces) (JR/i32 (+ _r 2))) (JR/i32 (+ ((_map :f_tileSurfaces) (JR/i32 (+ _r 2))) ((_map :f_tileSurfaces) _r))))
            (set ((_map :f_tileSurfaces) (JR/i32 (+ _r 3))) (JR/i32 (+ ((_map :f_tileSurfaces) (JR/i32 (+ _r 3))) ((_map :f_tileSurfaces) (JR/i32 (+ _r 1)))))))
                (do (set _r (JR/i32 (+ _r 4))))))))
    
(set jm_at (fn jm_at [this _map _cursor]
        (var _x (JR/i32 (- (JR/invoke (_cursor :f_gdObject) :jm_CenterX) (JR/invoke (_map :f_gdObject) :jm_X))))
        (var _y (JR/i32 (- (JR/invoke (_cursor :f_gdObject) :jm_CenterY) (JR/invoke (_map :f_gdObject) :jm_Y))))
        (if (or (or (or (< _x 0) (< _y 0)) (>= _x ((_map :f_gdObject) :f_width))) (>= _y ((_map :f_gdObject) :f_height)))
            (do
            (break (JR/i32 (- 1)))))
        (break (JR/i32 (+ (JR/imul (JR/idiv (JR/imul _y (this :f_rows)) ((_map :f_gdObject) :f_height)) (this :f_columns)) (JR/idiv (JR/imul _x (this :f_columns)) ((_map :f_gdObject) :f_width)))))))
    
(set jm_id (fn jm_id [this _cell]
        (if (or (< _cell 0) (>= _cell (length (this :f_ids)))) (JR/i32 (- 1)) ((this :f_ids) _cell))))
    
(set jm_set (fn jm_set [this _map _cell _value]
        (if (or (or (or (or (< _cell 0) (>= _cell (length (this :f_ids)))) (< _value (JR/i32 (- 1)))) (>= _value (length (this :f_solid)))) (= ((this :f_ids) _cell) _value))
            (do
            (break)))
        (set ((this :f_ids) _cell) _value)
        (JR/invoke this :jm_copyCell _cell)
        (JR/invoke this :jm_rebuild _map)))
    
(set jm_snap (fn jm_snap [this _map _cursor _cell]
        (if (< _cell 0)
            (do
            (break)))
        (var _x (JR/i32 (+ (JR/invoke (_map :f_gdObject) :jm_X) (JR/idiv (JR/imul (JR/i32 (+ (JR/i32 (* 2 (JR/irem _cell (this :f_columns)))) 1)) ((_map :f_gdObject) :f_width)) (JR/i32 (* 2 (this :f_columns)))))))
        (var _y (JR/i32 (+ (JR/invoke (_map :f_gdObject) :jm_Y) (JR/idiv (JR/imul (JR/i32 (+ (JR/i32 (* 2 (JR/idiv _cell (this :f_columns)))) 1)) ((_map :f_gdObject) :f_height)) (JR/i32 (* 2 (this :f_rows)))))))
        (JR/invoke _cursor :jm_setPosition (JR/i32 (- _x (JR/idiv ((_cursor :f_gdObject) :f_width) 2))) (JR/i32 (- _y (JR/idiv ((_cursor :f_gdObject) :f_height) 2))) (JR/invoke _cursor :jm_getZP))
        (JR/invoke _cursor :jm_updateGDObject 0)))

(set jproto @{:java-type "GDMutableGrid" :java-interfaces [] :jm_copyCell jm_copyCell :jm_copyCell_1 jm_copyCell :jm_rebuild jm_rebuild :types_jm_rebuild_1 ["Any" "GDGameLayer" ]  :jm_rebuild_1 jm_rebuild :jm_at jm_at :types_jm_at_2 ["Any" "GDGameLayer" "GDGameLayer" ]  :jm_at_2 jm_at :jm_id jm_id :jm_id_1 jm_id :jm_set jm_set :types_jm_set_3 ["Any" "GDGameLayer" "INT" "INT" ]  :jm_set_3 jm_set :jm_snap jm_snap :types_jm_snap_3 ["Any" "GDGameLayer" "GDGameLayer" "INT" ]  :jm_snap_3 jm_snap})


