;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Keep solver scratch objects scoped to one Box2D step. 
(ns GDPhysicsPool)

(JR/register 'GDPhysicsPool nil '[IWorldPool])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :pool nil)
  (JR/fdefault this :rotationStack nil)
  (JR/fdefault this :vectorStack nil)
  (JR/fdefault this :rotations 0)
  (JR/fdefault this :vectors 0)
    (JR/fset this :pool (DefaultWorldPool/jnew_2 (JR/sget 'World "WORLD_POOL_SIZE") (JR/sget 'World "WORLD_POOL_CONTAINER_SIZE")))
    (JR/fset this :rotationStack (JR/jvm-new java.util.ArrayList))
    (JR/fset this :vectorStack (JR/jvm-new java.util.ArrayList))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPhysicsPool)] (jinit_0 o) o))

    
(defn jm_step_4 [this p_world p_seconds p_velocityIterations p_positionIterations]
  (let [ l_world p_world l_seconds p_seconds l_velocityIterations p_velocityIterations l_positionIterations p_positionIterations l_startRotations (volatile! nil) l_startVectors (volatile! nil)]
        (vreset! l_startRotations (JR/fget this :rotations))
        (vreset! l_startVectors (JR/fget this :vectors))
        (JR/invoke l_world :jm_step_3 l_seconds l_velocityIterations l_positionIterations)
        (if (> (JR/fget this :rotations) @l_startRotations)
            (do
            (GDPhysicsPool/jm_pushRot_1 this (unchecked-int (unchecked-subtract (JR/fget this :rotations) @l_startRotations)))))
        (if (> (JR/fget this :vectors) @l_startVectors)
            (do
            (GDPhysicsPool/jm_pushVec2_1 this (unchecked-int (unchecked-subtract (JR/fget this :vectors) @l_startVectors)))))))
(JR/signature 'GDPhysicsPool :jm_step_4 "Lorg/jbox2d/dynamics/World;FII" 'jm_step_4)

    
(defn jm_popRot_0 [this]
  (let []
        (if (== (JR/fget this :rotations) (JR/invoke (JR/fget this :rotationStack) :jm_size_0))
            (do
            (JR/invoke (JR/fget this :rotationStack) :jm_add_1 (Rot/jnew_0))))
        (JR/invoke (JR/fget this :rotationStack) :jm_get_1 (JR/finc this :rotations 1 :int true))))

    
(defn jm_pushRot_1 [this p_count]
  (let [ l_count p_count]
        (if (or (< l_count 0) (> l_count (JR/fget this :rotations)))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException "Rotation pool underflow"))))
        (JR/fset this :rotations (unchecked-int (unchecked-subtract (JR/fget this :rotations) l_count)))))
(JR/signature 'GDPhysicsPool :jm_pushRot_1 "I" 'jm_pushRot_1)

    
(defn jm_popVec2_0 [this]
  (let []
        (if (== (JR/fget this :vectors) (JR/invoke (JR/fget this :vectorStack) :jm_size_0))
            (do
            (JR/invoke (JR/fget this :vectorStack) :jm_add_1 (Vec2/jnew_0))))
        (JR/invoke (JR/fget this :vectorStack) :jm_get_1 (JR/finc this :vectors 1 :int true))))

    
(defn jm_popVec2Array_1 [this p_count]
  (let [ l_count p_count l_values (volatile! nil) l_index (volatile! nil)]
        (vreset! l_values (JR/anew "Object" 1 l_count))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index l_count) (do (JR/vinc l_index 1 :int false))
            (JR/aset* @l_values @l_index (GDPhysicsPool/jm_popVec2_0 this))))
        @l_values))
(JR/signature 'GDPhysicsPool :jm_popVec2Array_1 "I" 'jm_popVec2Array_1)

    
(defn jm_pushVec2_1 [this p_count]
  (let [ l_count p_count]
        (if (or (< l_count 0) (> l_count (JR/fget this :vectors)))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException "Vector pool underflow"))))
        (JR/fset this :vectors (unchecked-int (unchecked-subtract (JR/fget this :vectors) l_count)))))
(JR/signature 'GDPhysicsPool :jm_pushVec2_1 "I" 'jm_pushVec2_1)

    
(defn jm_getPolyContactStack_0 [this]
  (let []
        (JR/invoke (JR/fget this :pool) :jm_getPolyContactStack_0)))

    
(defn jm_getCircleContactStack_0 [this]
  (let []
        (JR/invoke (JR/fget this :pool) :jm_getCircleContactStack_0)))

    
(defn jm_getPolyCircleContactStack_0 [this]
  (let []
        (JR/invoke (JR/fget this :pool) :jm_getPolyCircleContactStack_0)))

    
(defn jm_getEdgeCircleContactStack_0 [this]
  (let []
        (JR/invoke (JR/fget this :pool) :jm_getEdgeCircleContactStack_0)))

    
(defn jm_getEdgePolyContactStack_0 [this]
  (let []
        (JR/invoke (JR/fget this :pool) :jm_getEdgePolyContactStack_0)))

    
(defn jm_getChainCircleContactStack_0 [this]
  (let []
        (JR/invoke (JR/fget this :pool) :jm_getChainCircleContactStack_0)))

    
(defn jm_getChainPolyContactStack_0 [this]
  (let []
        (JR/invoke (JR/fget this :pool) :jm_getChainPolyContactStack_0)))

    
(defn jm_popVec3_0 [this]
  (let []
        (JR/invoke (JR/fget this :pool) :jm_popVec3_0)))

    
(defn jm_popVec3Array_1 [this p_count]
  (let [ l_count p_count]
        (JR/invoke (JR/fget this :pool) :jm_popVec3Array_1 l_count)))
(JR/signature 'GDPhysicsPool :jm_popVec3Array_1 "I" 'jm_popVec3Array_1)

    
(defn jm_pushVec3_1 [this p_count]
  (let [ l_count p_count]
        (JR/invoke (JR/fget this :pool) :jm_pushVec3_1 l_count)))
(JR/signature 'GDPhysicsPool :jm_pushVec3_1 "I" 'jm_pushVec3_1)

    
(defn jm_popMat22_0 [this]
  (let []
        (JR/invoke (JR/fget this :pool) :jm_popMat22_0)))

    
(defn jm_popMat22Array_1 [this p_count]
  (let [ l_count p_count]
        (JR/invoke (JR/fget this :pool) :jm_popMat22Array_1 l_count)))
(JR/signature 'GDPhysicsPool :jm_popMat22Array_1 "I" 'jm_popMat22Array_1)

    
(defn jm_pushMat22_1 [this p_count]
  (let [ l_count p_count]
        (JR/invoke (JR/fget this :pool) :jm_pushMat22_1 l_count)))
(JR/signature 'GDPhysicsPool :jm_pushMat22_1 "I" 'jm_pushMat22_1)

    
(defn jm_popMat33_0 [this]
  (let []
        (JR/invoke (JR/fget this :pool) :jm_popMat33_0)))

    
(defn jm_pushMat33_1 [this p_count]
  (let [ l_count p_count]
        (JR/invoke (JR/fget this :pool) :jm_pushMat33_1 l_count)))
(JR/signature 'GDPhysicsPool :jm_pushMat33_1 "I" 'jm_pushMat33_1)

    
(defn jm_popAABB_0 [this]
  (let []
        (JR/invoke (JR/fget this :pool) :jm_popAABB_0)))

    
(defn jm_popAABBArray_1 [this p_count]
  (let [ l_count p_count]
        (JR/invoke (JR/fget this :pool) :jm_popAABBArray_1 l_count)))
(JR/signature 'GDPhysicsPool :jm_popAABBArray_1 "I" 'jm_popAABBArray_1)

    
(defn jm_pushAABB_1 [this p_count]
  (let [ l_count p_count]
        (JR/invoke (JR/fget this :pool) :jm_pushAABB_1 l_count)))
(JR/signature 'GDPhysicsPool :jm_pushAABB_1 "I" 'jm_pushAABB_1)

    
(defn jm_getCollision_0 [this]
  (let []
        (JR/invoke (JR/fget this :pool) :jm_getCollision_0)))

    
(defn jm_getTimeOfImpact_0 [this]
  (let []
        (JR/invoke (JR/fget this :pool) :jm_getTimeOfImpact_0)))

    
(defn jm_getDistance_0 [this]
  (let []
        (JR/invoke (JR/fget this :pool) :jm_getDistance_0)))

    
(defn jm_getFloatArray_1 [this p_count]
  (let [ l_count p_count]
        (JR/invoke (JR/fget this :pool) :jm_getFloatArray_1 l_count)))
(JR/signature 'GDPhysicsPool :jm_getFloatArray_1 "I" 'jm_getFloatArray_1)

    
(defn jm_getIntArray_1 [this p_count]
  (let [ l_count p_count]
        (JR/invoke (JR/fget this :pool) :jm_getIntArray_1 l_count)))
(JR/signature 'GDPhysicsPool :jm_getIntArray_1 "I" 'jm_getIntArray_1)

    
(defn jm_getVec2Array_1 [this p_count]
  (let [ l_count p_count]
        (JR/invoke (JR/fget this :pool) :jm_getVec2Array_1 l_count)))
(JR/signature 'GDPhysicsPool :jm_getVec2Array_1 "I" 'jm_getVec2Array_1)



