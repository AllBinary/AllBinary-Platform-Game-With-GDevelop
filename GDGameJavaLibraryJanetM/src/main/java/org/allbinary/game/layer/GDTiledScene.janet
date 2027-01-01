# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/HashMap :as HashMap)
(import ../../../../java/util/Arrays :as Arrays)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Math :as Math)
(defn- GDWorldImage/jm_load [& args] (JR/call jfile "./GDWorldImage" "jm_load" args))

# Projects the imported Tiled layers and per-cell animation sequences. 
# Java class GDTiledScene
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_0 nil)
(var jnew_5 nil)
(var jm_add nil)
(var jm_update nil)
(JR/aliasClass (curenv) "GDTiledScene/")
(var MapData/jproto nil)
(var MapData/jnew_3 nil)

# Java member class MapData
(def- jenv_MapData (make-env (curenv)))
(each jform '[
# Java class MapData
(var jproto nil)
(var jnew_3 nil)

        
(set jnew_3 (fn jnew_3 [_tileSize _animated _layers]
    (var this (JR/constructorTable @{:jclass "MapData" :jname "org.allbinary.game.layer.MapData" :f_layers nil :f_animated false :f_tileSize 0} jproto))
        
        
        
            (set (this :f_tileSize) _tileSize)
            (set (this :f_animated) _animated)
            (set (this :f_layers) (array/new-filled (length _layers) nil))
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (length _layers))
                    (do
                (var _tokens (JR/invoke (_layers _i) :jm_split ","))
                (set ((this :f_layers) _i) (JR/tagArray "I" (array/new-filled (length _tokens) 0)))
                (do
                    (var _k 0)
                    (while (< (let [jv _k] jv) (length _tokens))
                        (do
                    (set (((this :f_layers) _i) _k) (Integer/jm_parseInt (_tokens _k))))
                        (do (set _k (JR/i32 (+ _k 1)))))))
                    (do (set _i (JR/i32 (+ _i 1))))))
    this))

(set jproto @{:java-type "MapData" :java-interfaces [] })

] (eval jform jenv_MapData))
(JR/mergeClass (curenv) jenv_MapData "MapData/")

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_0)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDTiledScene" :jname "org.allbinary.game.layer.GDTiledScene" :f_maps nil :f_atlas nil :f_frame nil :f_stride 0 :f_width 0 :f_height 0 :f_fps 0.0 :f_elapsed 0.0 :f_lastIndex 0 :f_lastMode nil :f_lastFile nil :f_lastFrame 0 :f_tick 0 :f_file nil :f_mode nil :f_index 0 :f_speed 0.0} jproto))
    (put this :f_maps (HashMap/jnew_0))
    (put this :f_atlas (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_frame (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    
    
    
    (put this :f_lastIndex (JR/i32 (- 1)))
    (put this :f_lastMode "")
    (put this :f_lastFile "")
    (put this :f_lastFrame (JR/i32 (- 1)))
    
    (put this :f_file "")
    (put this :f_mode "")
    
    
    this))
    
(set jnew_5 (fn jnew_5 [_file _mode _index _fps _speed]
    (var this (JR/constructorTable @{:jclass "GDTiledScene" :jname "org.allbinary.game.layer.GDTiledScene" :f_maps nil :f_atlas nil :f_frame nil :f_stride 0 :f_width 0 :f_height 0 :f_fps 0.0 :f_elapsed 0.0 :f_lastIndex 0 :f_lastMode nil :f_lastFile nil :f_lastFrame 0 :f_tick 0 :f_file nil :f_mode nil :f_index 0 :f_speed 0.0} jproto))
    (put this :f_maps (HashMap/jnew_0))
    (put this :f_atlas (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_frame (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    
    
    
    (put this :f_lastIndex (JR/i32 (- 1)))
    (put this :f_lastMode "")
    (put this :f_lastFile "")
    (put this :f_lastFrame (JR/i32 (- 1)))
    
    (put this :f_file "")
    (put this :f_mode "")
    
    
        (set (this :f_file) _file)
        (set (this :f_mode) _mode)
        (set (this :f_index) _index)
        (set (this :f_fps) _fps)
        (set (this :f_speed) _speed)
    this))
    
(set jm_add (fn jm_add [this _file _texture _w _h _tileSize _animated _layers]
        (if (= (length (this :f_atlas)) 0)
            (do
            (var _source (GDWorldImage/jm_load _texture))
            (set (this :f_stride) (JR/invoke _source :jm_getWidth))
            (set (this :f_atlas) (JR/tagArray "I" (array/new-filled (JR/imul (this :f_stride) (JR/invoke _source :jm_getHeight)) 0)))
            (JR/invoke _source :jm_getRGB (this :f_atlas) 0 (this :f_stride) 0 0 (this :f_stride) (JR/invoke _source :jm_getHeight))
            (set (this :f_width) _w)
            (set (this :f_height) _h)
            (set (this :f_frame) (JR/tagArray "I" (array/new-filled (JR/imul _w _h) 0)))))
        (if (or (not= (this :f_width) _w) (not= (this :f_height) _h))
            (do
            (error (JR/newException "IllegalArgumentException" (string "Inconsistent map size " (JR/str _file))))))
        (JR/invoke (this :f_maps) :jm_put _file (MapData/jnew_3 _tileSize _animated _layers))))
    
(set jm_update (fn jm_update [this _image _milliseconds]
    (label jreturn
        (var _map (JR/invoke (this :f_maps) :jm_get (this :f_file)))
        (if (nil? _map)
            (do
            (error (JR/newException "IllegalArgumentException" (string "Unknown Tiled map " (JR/str (this :f_file)))))))
        (if (and (and (_map :f_animated) (> (this :f_speed) 0)) (> (this :f_fps) 0))
            (do
            (set (this :f_elapsed) (+ (this :f_elapsed) (* (* (* (JR/l2d _milliseconds) 0.001) (this :f_fps)) (this :f_speed))))
            (var _frames (JR/d2i (this :f_elapsed)))
            (set (this :f_tick) (JR/i32 (+ (this :f_tick) _frames)))
            (set (this :f_elapsed) (- (this :f_elapsed) _frames))))
        (if (and (and (and (= (this :f_tick) (this :f_lastFrame)) (= (this :f_index) (this :f_lastIndex))) (= (this :f_mode) (this :f_lastMode))) (= (this :f_file) (this :f_lastFile)))
            (do
            (return jreturn)))
        (Arrays/jm_fill (this :f_frame) 0)
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (length (_map :f_layers)))
                (while true
            (var _layer ((_map :f_layers) _i))
            (if (if (= "index" (this :f_mode)) (not= _i (this :f_index)) (and (= "visible" (this :f_mode)) (= (_layer 0) 0)))
                (do
                (break)))
            (var _size (_map :f_tileSize))
            (var _offset 1)
            (do
                (while (< _offset (length _layer))
                    (do
                (var _x (_layer (do (def jold _offset) (set _offset (JR/i32 (+ _offset 1))) jold)))
                (var _y (_layer (do (def jold _offset) (set _offset (JR/i32 (+ _offset 1))) jold)))
                (var _flags (_layer (do (def jold _offset) (set _offset (JR/i32 (+ _offset 1))) jold)))
                (var _count (_layer (do (def jold _offset) (set _offset (JR/i32 (+ _offset 1))) jold)))
                (var _sample (JR/add _offset (JR/i32 (* (JR/math_floorMod (this :f_tick) _count) 2)) true))
                (var _u (_layer _sample))
                (var _v (_layer (JR/i32 (+ _sample 1))))
                (set _offset (JR/i32 (+ _offset (JR/i32 (* _count 2)))))
                (do
                    (var _dy 0)
                    (while (< (let [jv _dy] jv) _size)
                        (while true
                    (if (or (< (JR/i32 (+ _y _dy)) 0) (>= (JR/i32 (+ _y _dy)) (this :f_height)))
                        (do
                        (break)))
                    (var _iy (if (= (JR/bitAnd _flags 2) 0) _dy (JR/i32 (- (JR/i32 (- _size 1)) _dy))))
                    (do
                        (var _dx 0)
                        (while (< (let [jv _dx] jv) _size)
                            (while true
                        (if (or (< (JR/i32 (+ _x _dx)) 0) (>= (JR/i32 (+ _x _dx)) (this :f_width)))
                            (do
                            (break)))
                        (var _ix (if (= (JR/bitAnd _flags 4) 0) _dx (JR/i32 (- (JR/i32 (- _size 1)) _dx))))
                        (var _pixel (if (= (JR/bitAnd _flags 1) 0) ((this :f_atlas) (JR/i32 (+ (JR/i32 (+ (JR/imul (JR/i32 (+ _v _iy)) (this :f_stride)) _u)) _ix))) ((this :f_atlas) (JR/i32 (+ (JR/i32 (+ (JR/imul (JR/i32 (+ _v _ix)) (this :f_stride)) _u)) _iy)))))
                        (if (not= (JR/urshift _pixel 24) 0)
                            (do
                            (set ((this :f_frame) (JR/i32 (+ (JR/i32 (+ (JR/imul (JR/i32 (+ _y _dy)) (this :f_width)) _x)) _dx))) _pixel))) (break))
                            (do (set _dx (JR/i32 (+ _dx 1)))))) (break))
                        (do (set _dy (JR/i32 (+ _dy 1))))))))) (break))
                (do (set _i (JR/i32 (+ _i 1))))))
        (set (this :f_lastFrame) (this :f_tick))
        (set (this :f_lastIndex) (this :f_index))
        (set (this :f_lastMode) (this :f_mode))
        (set (this :f_lastFile) (this :f_file))
        (JR/invoke _image :jm_setFrame (this :f_frame)))))

(set jproto @{:java-type "GDTiledScene" :java-interfaces [] :jm_add jm_add :types_jm_add_7 ["Any" "String" "String" "INT" "INT" "INT" "BOOLEAN" "[String" ]  :jm_add_7 jm_add :jm_update jm_update :types_jm_update_2 ["Any" "GDWorldImage" "LONG" ]  :jm_update_2 jm_update})


