# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/HashSet :as HashSet)
(import ../../../../java/lang/Math :as Math)

# Tracks the drag preview independently of the committed selection. 
# Java class GDRtsSelection
(var jproto nil)
(var jnew_0 nil)
(var jm_reset nil)
(var jm_contains nil)
(var jm_update nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDRtsSelection" :jname "org.allbinary.game.canvas.GDRtsSelection" :f_selected nil :f_preview nil :f_startX 0 :f_startY 0 :f_dragging false :f_additive false :f_subtractive false} jproto))
    (put this :f_selected (HashSet/jnew_0))
    (put this :f_preview (HashSet/jnew_0))
    
    
    
    
    
    this))

    
(set jm_reset (fn jm_reset [this]
        (JR/invoke (this :f_selected) :jm_clear)
        (JR/invoke (this :f_preview) :jm_clear)
        (set (this :f_dragging) false)))
    
(set jm_contains (fn jm_contains [this _unit _pending]
        (JR/invoke (if _pending (this :f_preview) (this :f_selected)) :jm_contains _unit)))
    
(set jm_update (fn jm_update [this _state _units _painter _x _y _button _add _subtract _color]
    (label jreturn
        (JR/invoke (JR/invoke _painter :jm_control) :jm_beginFrame)
        (var _pressed (JR/invoke _state :jm_pointerDown _button))
        (if (and _pressed (not (this :f_dragging)))
            (do
            (set (this :f_dragging) true)
            (set (this :f_startX) _x)
            (set (this :f_startY) _y)
            (set (this :f_additive) (JR/invoke _state :jm_held _add))
            (set (this :f_subtractive) (JR/invoke _state :jm_held _subtract))
            (if (and (not (this :f_additive)) (not (this :f_subtractive)))
                (do
                (JR/invoke (this :f_selected) :jm_clear)))))
        (if (not (this :f_dragging))
            (do
            (return jreturn)))
        (var _left (min (this :f_startX) _x))
        (var _right (max (this :f_startX) _x))
        (var _top (min (this :f_startY) _y))
        (var _bottom (max (this :f_startY) _y))
        (var _box (and (not= _left _right) (not= _top _bottom)))
        (if (and _pressed _box)
            (do
            (JR/invoke (JR/invoke _painter :jm_control) :jm_rectangle _left _top _right _bottom _color)))
        (JR/invoke (this :f_preview) :jm_clear)
        (do (def jeach (JR/iterableValues _units)) (var jindex 0)
            (while (< jindex (length jeach)) (var _unit (jeach jindex)) (++ jindex)
                (while true
            (if (JR/invoke _unit :jm_isDestroyed)
                (do
                (JR/invoke (this :f_selected) :jm_remove _unit)
                (break)))
            (var _anyType (_unit :f_gdObject))
            (var _centerX (JR/i32 (- (JR/invoke _anyType :jm_CenterX) (JR/invoke _unit :jm_spriteOriginX))))
            (var _centerY (JR/i32 (- (JR/invoke _anyType :jm_CenterY) (JR/invoke _unit :jm_spriteOriginY))))
            (var _contains (if _box (and (and (and (>= _centerX _left) (<= _centerX _right)) (>= _centerY _top)) (<= _centerY _bottom)) (JR/invoke _unit :jm_pathContains _x _y)))
            (if _contains
                (do
                (JR/invoke (this :f_preview) :jm_add _unit))) (break))))
        (if (not _pressed)
            (do
            (if (this :f_subtractive)
                (do
                (JR/invoke (this :f_selected) :jm_removeAll (this :f_preview)))
                (do
                (JR/invoke (this :f_selected) :jm_addAll (this :f_preview))))
            (JR/invoke (this :f_preview) :jm_clear)
            (set (this :f_dragging) false))))))

(set jproto @{:java-type "GDRtsSelection" :java-interfaces [] :jm_reset jm_reset :jm_reset_0 jm_reset :jm_contains jm_contains :types_jm_contains_2 ["Any" "GDGameLayer" "BOOLEAN" ]  :jm_contains_2 jm_contains :jm_update jm_update :types_jm_update_9 ["Any" "GDInstructionState" "ArrayList" "GDGameLayer" "INT" "INT" "String" "String" "String" "INT" ]  :jm_update_9 jm_update})


