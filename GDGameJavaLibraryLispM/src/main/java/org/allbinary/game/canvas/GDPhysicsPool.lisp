;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Keep solver scratch objects scoped to one Box2D step. 
(defclass GDPhysicsPool (JObject)
  ((f_pool :initform nil)
   (f_rotationStack :initform nil)
   (f_vectorStack :initform nil)
   (f_rotations :initform 0)
   (f_vectors :initform 0)))

(JR.registerInterfaces (quote GDPhysicsPool) (quote (IWorldPool )))

(defun GDPhysicsPool.jnew_0 ()
  (let ((this (make-instance 'GDPhysicsPool)))
    (GDPhysicsPool.jinit_0 this)
    this))

(defun GDPhysicsPool.jinit_0 (this)
    (setf (slot-value this 'f_pool) (DefaultWorldPool.jnew_2 (World.jstatic_WORLD_POOL_SIZE) (World.jstatic_WORLD_POOL_CONTAINER_SIZE)))
    (setf (slot-value this 'f_rotationStack) (ArrayList.jnew_0))
    (setf (slot-value this 'f_vectorStack) (ArrayList.jnew_0))
    
    
  this)

    
(unless (fboundp 'jm_step_4) (defgeneric jm_step_4 (this p1 p2 p3 p4)))
(defmethod jm_step_4 ((this GDPhysicsPool) _world _seconds _velocityIterations _positionIterations)
  (declare (ignorable this _world _seconds _velocityIterations _positionIterations))
  (let (_startRotations _startVectors)
  (declare (ignorable _startRotations _startVectors))
    (block jreturn
        (setf _startRotations (JR.lexicalField this 'f_rotations))
        (setf _startVectors (JR.lexicalField this 'f_vectors))
        (jm_step_3 _world _seconds _velocityIterations _positionIterations)
        (if (> (JR.lexicalField this 'f_rotations) _startRotations)
            (progn
            (jm_pushRot_1 this (JR.i32 (- (JR.lexicalField this 'f_rotations) _startRotations)))))
        (if (> (JR.lexicalField this 'f_vectors) _startVectors)
            (progn
            (jm_pushVec2_1 this (JR.i32 (- (JR.lexicalField this 'f_vectors) _startVectors))))))))

    
(unless (fboundp 'jm_popRot_0) (defgeneric jm_popRot_0 (this)))
(defmethod jm_popRot_0 ((this GDPhysicsPool))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (= (JR.lexicalField this 'f_rotations) (jm_size_0 (JR.lexicalField this 'f_rotationStack)))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_rotationStack) (Rot.jnew_0))))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_rotationStack) (prog1 (JR.lexicalField this 'f_rotations) (setf (JR.lexicalField this 'f_rotations) (JR.i32 (+ (JR.lexicalField this 'f_rotations) 1)))))))))

    
(unless (fboundp 'jm_pushRot_1) (defgeneric jm_pushRot_1 (this p1)))
(defmethod jm_pushRot_1 ((this GDPhysicsPool) _count)
  (declare (ignorable this _count))
  (let ()
    (block jreturn
        (if (or (< _count 0) (> _count (JR.lexicalField this 'f_rotations)))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" "Rotation pool underflow"))))
        (setf (JR.lexicalField this 'f_rotations) (JR.i32 (- (JR.lexicalField this 'f_rotations) _count))))))

    
(unless (fboundp 'jm_popVec2_0) (defgeneric jm_popVec2_0 (this)))
(defmethod jm_popVec2_0 ((this GDPhysicsPool))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (= (JR.lexicalField this 'f_vectors) (jm_size_0 (JR.lexicalField this 'f_vectorStack)))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_vectorStack) (Vec2.jnew_0))))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_vectorStack) (prog1 (JR.lexicalField this 'f_vectors) (setf (JR.lexicalField this 'f_vectors) (JR.i32 (+ (JR.lexicalField this 'f_vectors) 1)))))))))

    
(unless (fboundp 'jm_popVec2Array_1) (defgeneric jm_popVec2Array_1 (this p1)))
(defmethod jm_popVec2Array_1 ((this GDPhysicsPool) _count)
  (declare (ignorable this _count))
  (let (_values _index)
  (declare (ignorable _values _index))
    (block jreturn
        (setf _values (JR.newArray nil _count))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _count) do
                (block jcontinue
            (setf (aref _values _index) (jm_popVec2_0 this)))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn _values))))

    
(unless (fboundp 'jm_pushVec2_1) (defgeneric jm_pushVec2_1 (this p1)))
(defmethod jm_pushVec2_1 ((this GDPhysicsPool) _count)
  (declare (ignorable this _count))
  (let ()
    (block jreturn
        (if (or (< _count 0) (> _count (JR.lexicalField this 'f_vectors)))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" "Vector pool underflow"))))
        (setf (JR.lexicalField this 'f_vectors) (JR.i32 (- (JR.lexicalField this 'f_vectors) _count))))))

    
(unless (fboundp 'jm_getPolyContactStack_0) (defgeneric jm_getPolyContactStack_0 (this)))
(defmethod jm_getPolyContactStack_0 ((this GDPhysicsPool))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getPolyContactStack_0 (JR.lexicalField this 'f_pool))))))

    
(unless (fboundp 'jm_getCircleContactStack_0) (defgeneric jm_getCircleContactStack_0 (this)))
(defmethod jm_getCircleContactStack_0 ((this GDPhysicsPool))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getCircleContactStack_0 (JR.lexicalField this 'f_pool))))))

    
(unless (fboundp 'jm_getPolyCircleContactStack_0) (defgeneric jm_getPolyCircleContactStack_0 (this)))
(defmethod jm_getPolyCircleContactStack_0 ((this GDPhysicsPool))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getPolyCircleContactStack_0 (JR.lexicalField this 'f_pool))))))

    
(unless (fboundp 'jm_getEdgeCircleContactStack_0) (defgeneric jm_getEdgeCircleContactStack_0 (this)))
(defmethod jm_getEdgeCircleContactStack_0 ((this GDPhysicsPool))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getEdgeCircleContactStack_0 (JR.lexicalField this 'f_pool))))))

    
(unless (fboundp 'jm_getEdgePolyContactStack_0) (defgeneric jm_getEdgePolyContactStack_0 (this)))
(defmethod jm_getEdgePolyContactStack_0 ((this GDPhysicsPool))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getEdgePolyContactStack_0 (JR.lexicalField this 'f_pool))))))

    
(unless (fboundp 'jm_getChainCircleContactStack_0) (defgeneric jm_getChainCircleContactStack_0 (this)))
(defmethod jm_getChainCircleContactStack_0 ((this GDPhysicsPool))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getChainCircleContactStack_0 (JR.lexicalField this 'f_pool))))))

    
(unless (fboundp 'jm_getChainPolyContactStack_0) (defgeneric jm_getChainPolyContactStack_0 (this)))
(defmethod jm_getChainPolyContactStack_0 ((this GDPhysicsPool))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getChainPolyContactStack_0 (JR.lexicalField this 'f_pool))))))

    
(unless (fboundp 'jm_popVec3_0) (defgeneric jm_popVec3_0 (this)))
(defmethod jm_popVec3_0 ((this GDPhysicsPool))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_popVec3_0 (JR.lexicalField this 'f_pool))))))

    
(unless (fboundp 'jm_popVec3Array_1) (defgeneric jm_popVec3Array_1 (this p1)))
(defmethod jm_popVec3Array_1 ((this GDPhysicsPool) _count)
  (declare (ignorable this _count))
  (let ()
    (block jreturn
        (return-from jreturn (jm_popVec3Array_1 (JR.lexicalField this 'f_pool) _count)))))

    
(unless (fboundp 'jm_pushVec3_1) (defgeneric jm_pushVec3_1 (this p1)))
(defmethod jm_pushVec3_1 ((this GDPhysicsPool) _count)
  (declare (ignorable this _count))
  (let ()
    (block jreturn
        (jm_pushVec3_1 (JR.lexicalField this 'f_pool) _count))))

    
(unless (fboundp 'jm_popMat22_0) (defgeneric jm_popMat22_0 (this)))
(defmethod jm_popMat22_0 ((this GDPhysicsPool))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_popMat22_0 (JR.lexicalField this 'f_pool))))))

    
(unless (fboundp 'jm_popMat22Array_1) (defgeneric jm_popMat22Array_1 (this p1)))
(defmethod jm_popMat22Array_1 ((this GDPhysicsPool) _count)
  (declare (ignorable this _count))
  (let ()
    (block jreturn
        (return-from jreturn (jm_popMat22Array_1 (JR.lexicalField this 'f_pool) _count)))))

    
(unless (fboundp 'jm_pushMat22_1) (defgeneric jm_pushMat22_1 (this p1)))
(defmethod jm_pushMat22_1 ((this GDPhysicsPool) _count)
  (declare (ignorable this _count))
  (let ()
    (block jreturn
        (jm_pushMat22_1 (JR.lexicalField this 'f_pool) _count))))

    
(unless (fboundp 'jm_popMat33_0) (defgeneric jm_popMat33_0 (this)))
(defmethod jm_popMat33_0 ((this GDPhysicsPool))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_popMat33_0 (JR.lexicalField this 'f_pool))))))

    
(unless (fboundp 'jm_pushMat33_1) (defgeneric jm_pushMat33_1 (this p1)))
(defmethod jm_pushMat33_1 ((this GDPhysicsPool) _count)
  (declare (ignorable this _count))
  (let ()
    (block jreturn
        (jm_pushMat33_1 (JR.lexicalField this 'f_pool) _count))))

    
(unless (fboundp 'jm_popAABB_0) (defgeneric jm_popAABB_0 (this)))
(defmethod jm_popAABB_0 ((this GDPhysicsPool))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_popAABB_0 (JR.lexicalField this 'f_pool))))))

    
(unless (fboundp 'jm_popAABBArray_1) (defgeneric jm_popAABBArray_1 (this p1)))
(defmethod jm_popAABBArray_1 ((this GDPhysicsPool) _count)
  (declare (ignorable this _count))
  (let ()
    (block jreturn
        (return-from jreturn (jm_popAABBArray_1 (JR.lexicalField this 'f_pool) _count)))))

    
(unless (fboundp 'jm_pushAABB_1) (defgeneric jm_pushAABB_1 (this p1)))
(defmethod jm_pushAABB_1 ((this GDPhysicsPool) _count)
  (declare (ignorable this _count))
  (let ()
    (block jreturn
        (jm_pushAABB_1 (JR.lexicalField this 'f_pool) _count))))

    
(unless (fboundp 'jm_getCollision_0) (defgeneric jm_getCollision_0 (this)))
(defmethod jm_getCollision_0 ((this GDPhysicsPool))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getCollision_0 (JR.lexicalField this 'f_pool))))))

    
(unless (fboundp 'jm_getTimeOfImpact_0) (defgeneric jm_getTimeOfImpact_0 (this)))
(defmethod jm_getTimeOfImpact_0 ((this GDPhysicsPool))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getTimeOfImpact_0 (JR.lexicalField this 'f_pool))))))

    
(unless (fboundp 'jm_getDistance_0) (defgeneric jm_getDistance_0 (this)))
(defmethod jm_getDistance_0 ((this GDPhysicsPool))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getDistance_0 (JR.lexicalField this 'f_pool))))))

    
(unless (fboundp 'jm_getFloatArray_1) (defgeneric jm_getFloatArray_1 (this p1)))
(defmethod jm_getFloatArray_1 ((this GDPhysicsPool) _count)
  (declare (ignorable this _count))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getFloatArray_1 (JR.lexicalField this 'f_pool) _count)))))

    
(unless (fboundp 'jm_getIntArray_1) (defgeneric jm_getIntArray_1 (this p1)))
(defmethod jm_getIntArray_1 ((this GDPhysicsPool) _count)
  (declare (ignorable this _count))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getIntArray_1 (JR.lexicalField this 'f_pool) _count)))))

    
(unless (fboundp 'jm_getVec2Array_1) (defgeneric jm_getVec2Array_1 (this p1)))
(defmethod jm_getVec2Array_1 ((this GDPhysicsPool) _count)
  (declare (ignorable this _count))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getVec2Array_1 (JR.lexicalField this 'f_pool) _count)))))
(JR.inheritStatics "GDPhysicsPool" "IWorldPool")


(JR.classPackage "GDPhysicsPool" "org.allbinary.game.canvas")

