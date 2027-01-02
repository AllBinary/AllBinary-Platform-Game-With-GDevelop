{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDLinkedGrid where

import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified JavaForEach
import qualified GDLinkedGridNode -- same package or java.lang
import qualified GDInstruction -- same package or java.lang
import qualified Motion -- same package or java.lang
import qualified GDInstanceSelection -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified WeakHashMap -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified GDInstructionOperands -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified IdentityHashMap -- java.util.IdentityHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDLinkedGrid = GDLinkedGrid
    { header_ :: JavaHeader
    }

instance JavaNull GDLinkedGrid where
    javaNull = javaNullRecord "GDLinkedGrid"

instance JavaEquals GDLinkedGrid where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDLinkedGrid where
    (==) = jrecordEquals

instance JavaObjectClass GDLinkedGrid where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDLinkedGrid"

dISTANCE :: String
dISTANCE = "__linkTools.weightSum"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDLinkedGrid
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDLinkedGrid header_
    jregisterLevel header_ this
    pure this

initFields_ :: GDLinkedGrid -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDLinkedGrid
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDLinkedGrid -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


enqueue :: ArrayList.ArrayList -> GDLinkedGridNode.GDLinkedGridNode -> IO (())
enqueue open node = do
        left <- newIORef =<< jpure (0 :: Int)
        right <- newIORef =<< (ArrayList.size open)
        fix $ \loop -> pure () >>= \() -> readIORef left >>= \javaGuardValue_ -> when (javaGuardValue_ < (jget right)) $ javaIteration (loop) $ do
            middle <- jpure ((jidiv ((jint ((jget left) + (jget right)))) 2))
            hoisted_N66209 <- (ArrayList.get open middle)
            current <- jpure ((javaCast hoisted_N66209 :: GDLinkedGridNode.GDLinkedGridNode))
            if (((jget (current).cost) < (jget (node).cost)) || ((((jget (current).cost) == (jget (node).cost)) && ((jget (current).depth) < (jget (node).depth))))) then do
                jset right (middle)
            else do
                jset left ((jint (middle + 1)))
        Control.Monad.void (ArrayList.add_2 open (jget left) node)
        pure ()


-- throws Exception
pathAction :: GDInstruction.GDInstruction -> String -> IO (Bool)
pathAction data_ !operation = do
        hoisted_N71265 <- (GDInstruction.p data_ 0)
        Control.Monad.void (GDInstruction.collect data_ (hoisted_N71265) (jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selection))
        terrain <- (ArrayList.new_)
        destinations <- (ArrayList.new_)
        when (operation == "MoveTo") $ do
            hoisted_N71497 <- (GDInstruction.p data_ 2)
            Control.Monad.void (GDInstruction.collect data_ (hoisted_N71497) terrain)
            hoisted_N71560 <- (GDInstruction.p data_ 3)
            Control.Monad.void (GDInstruction.collect data_ (hoisted_N71560) destinations)
        result <- newIORef =<< jpure (False :: Bool)
        jset (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selected (0)
        fix $ \loop -> pure () >>= \() -> when ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selected) < (jio (ArrayList.size ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selection))))) $ javaIteration (do { jset (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selected (jint ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selected) + 1)); loop }) $ do
            hoisted_N71660 <- (ArrayList.get ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selection)) (jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selected))
            actor <- jpure ((javaCast hoisted_N71660 :: GDGameLayer.GDGameLayer))
            (GDGameLayer.isDestroyed actor) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            when (operation == "MoveTo") $ do
                motion <- (Motion.new_)
                (Motion.route motion data_ actor terrain destinations (jio (GDInstruction.text data_ (jio (GDInstruction.p data_ 4))))) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                    Control.Monad.void (WeakHashMap.put ((jget ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state)).linkMotion)) actor motion)
                    jset result (True)
                else do
                    Control.Monad.void (WeakHashMap.remove ((jget ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state)).linkMotion)) actor)
                throwIO JavaContinue
            hoisted_N72158 <- (WeakHashMap.get ((jget ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state)).linkMotion)) actor)
            motion <- jpure ((javaCast hoisted_N72158 :: Motion.Motion))
            when (motion == javaNull) $ do
                throwIO JavaContinue
            if (operation == "ForgetPath") then do
                Control.Monad.void (WeakHashMap.remove ((jget ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state)).linkMotion)) actor)
                jset result (True)
            else when ((((operation == "HasReachedNode") && (jget (motion).atNode)) || ((operation == "HasReachedDestination") && (jio (Motion.arrived motion)))) || ((operation == "IsMoving") && (jio (Motion.moving motion)))) $ do
                jset result (True)
        jpure ((jget result))


-- throws Exception
reach :: GDInstruction.GDInstruction -> Int -> Bool -> IO (Bool)
reach data_ !node !weighted = do
    javaCatchReturn $ do
        matches <- (GDInstructionState.picks ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state)) node)
        Control.Monad.void (GDInstanceSelection.reset matches)
        candidates <- (ArrayList.new_)
        hoisted_N73001 <- (GDInstruction.p data_ 1)
        Control.Monad.void (GDInstruction.collectScene data_ (hoisted_N73001) candidates)
        jpure (candidates) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            Control.Monad.void (GDInstanceSelection.consider matches (jget layer))
        hoisted_N73150 <- (GDInstruction.p data_ 1)
        Control.Monad.void (GDInstruction.collect data_ (hoisted_N73150) candidates)
        available <- (IdentityHashMap.new_)
        jpure (candidates) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget layer))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                Control.Monad.void (IdentityHashMap.put available (jget layer) (True))
        targets <- (ArrayList.new_)
        hoisted_N73486 <- (GDInstruction.p data_ 2)
        Control.Monad.void (GDInstruction.collect data_ (hoisted_N73486) targets)
        (ArrayList.isEmpty targets) >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (IdentityHashMap.isEmpty available))) $ do
            javaReturn (False :: Bool)
        initial <- jpure ((if weighted then (jio (GDInstruction.text data_ (jio (GDInstruction.p data_ 3)))) else ""))
        limit <- (GDInstruction.n data_ (if weighted then 4 else 3))
        hoisted_N73812 <- (GDInstruction.p data_ (if weighted then 5 else 4))
        costClass <- (GDInstruction.text data_ (hoisted_N73812))
        maxDepth <- jpure ((if weighted then (jio (GDInstruction.n data_ 6)) else (Prelude.fromIntegral (2147483647 :: Int))))
        skipFirst <- jpure ((weighted && (((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower (jio (GDInstruction.p data_ 7))) || (Prelude.map Data.Char.toLower "true" == Prelude.map Data.Char.toLower (jio (GDInstruction.p data_ 7)))))))
        path <- jpure ((jconcatStrings [("linktools_Cost."), (costClass)]))
        open <- (ArrayList.new_)
        jpure (targets) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \target -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget target))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            start <- jpure ((if (Prelude.null initial) then (0 :: Double) else (jio (GDInstruction.numericVariable data_ (jget ((jget target)).gdObject) initial))))
            hoisted_N74427 <- jpure ((jget ((jget target)).gdObject))
            Control.Monad.void (GDInstructionVariables.set ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).variables)) (hoisted_N74427) (GDLinkedGrid.dISTANCE) (Prelude.realToFrac start :: Double))
            hoisted_N74519 <- (GDLinkedGridNode.new_3 (jget target) start 0)
            Control.Monad.void (GDLinkedGrid.enqueue open (hoisted_N74519))
        found <- newIORef =<< jpure (False :: Bool)
        fix $ \loop -> pure () >>= \() -> (ArrayList.isEmpty open) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ javaIteration (loop) $ do
            hoisted_N74686 <- (ArrayList.size open)
            hoisted_N74661 <- (ArrayList.remove open (jint (hoisted_N74686 - 1)))
            current <- jpure ((javaCast hoisted_N74661 :: GDLinkedGridNode.GDLinkedGridNode))
            when (((Prelude.fromIntegral (jget (current).depth))) >= maxDepth) $ do
                throwIO JavaContinue
            links <- jpure ((jget ((jget (current).layer)).linkedGDGameLayerList))
            forM_ [0 .. (jio (BasicArrayList.size links)) - 1] $ \i -> javaIteration (pure ()) $ do
                hoisted_N74890 <- (BasicArrayList.get links i)
                next <- jpure ((javaCast hoisted_N74890 :: GDGameLayer.GDGameLayer))
                (IdentityHashMap.containsKey available next) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    throwIO JavaContinue
                when ((Prelude.not (Prelude.null costClass)) && (Prelude.not (jio (GDInstructionVariables.has ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).variables)) (jget (next).gdObject) path)))) $ do
                    throwIO JavaContinue
                terrain <- jpure ((if (Prelude.null costClass) then (1 :: Double) else (jio (GDInstruction.numericVariable data_ (jget (next).gdObject) path))))
                cost <- jpure ((if ((terrain == ((0 :: Double))) || weighted) then terrain else (1 :: Double)))
                when (((jget (current).cost) + cost) > limit) $ do
                    throwIO JavaContinue
                sum <- jpure ((if (skipFirst && ((jget (current).depth) == 0)) then (jget (current).cost) else ((jget (current).cost) + cost)))
                Control.Monad.void (IdentityHashMap.remove available next)
                Control.Monad.void (GDInstanceSelection.include matches next)
                jset found (True)
                hoisted_N75657 <- jpure ((jget (next).gdObject))
                Control.Monad.void (GDInstructionVariables.set ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).variables)) (hoisted_N75657) (GDLinkedGrid.dISTANCE) (Prelude.realToFrac sum :: Double))
                hoisted_N75749 <- (GDLinkedGridNode.new_3 next sum (jint ((jget (current).depth) + 1)))
                Control.Monad.void (GDLinkedGrid.enqueue open (hoisted_N75749))
        jpure ((jget found))


-- throws Exception
snap :: GDInstruction.GDInstruction -> IO (Bool)
snap data_ = do
    javaCatchReturn $ do
        width <- (GDInstruction.n data_ 2)
        height <- (GDInstruction.n data_ 3)
        when (Prelude.not (((width > ((0 :: Double))) && (height > ((0 :: Double)))))) $ do
            javaReturn (False :: Bool)
        offsetX <- (GDInstruction.n data_ 4)
        offsetY <- (GDInstruction.n data_ 5)
        hoisted_N76385 <- (GDInstruction.p data_ 1)
        Control.Monad.void (GDInstruction.collect data_ (hoisted_N76385) (jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selection))
        jpure ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget layer))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            hoisted_N76514 <- (GDObject.x ((jget ((jget layer)).gdObject)))
            x <- jpure ((((((Prelude.fromIntegral hoisted_N76514)) - offsetX)) / width))
            hoisted_N76616 <- (GDObject.y ((jget ((jget layer)).gdObject)))
            y <- jpure ((((((Prelude.fromIntegral hoisted_N76616)) - offsetY)) / height))
            col <- newIORef =<< jpure ((jroundd (((2 :: Double)) * x)) :: Int64)
            row <- newIORef =<< jpure ((jroundd (((2 :: Double)) * y)) :: Int64)
            when ((jlrem (((jget col) + (jget row))) ((2 :: Int64))) /= ((0 :: Int64))) $ do
                dx <- jpure ((x - (((Prelude.fromIntegral (jget col))) * 0.5)))
                dy <- jpure ((y - (((Prelude.fromIntegral (jget row))) * 0.5)))
                if ((Prelude.abs dx) > (Prelude.abs dy)) then do
                    jset col (((jget col) + (Prelude.fromIntegral (if (dx > ((0 :: Double))) then 1 else (Prelude.negate 1)))))
                else do
                    jset row (((jget row) + (Prelude.fromIntegral (if (dy > ((0 :: Double))) then 1 else (Prelude.negate 1)))))
            hoisted_N77452 <- (GDGameLayer.getZP ((jget layer)))
            Control.Monad.void (GDGameLayer.setPosition ((jget layer)) (jint (Prelude.fromIntegral (jroundd (offsetX + ((((Prelude.fromIntegral (jget col))) * 0.5) * width))))) (jint (Prelude.fromIntegral (jroundd (offsetY + ((((Prelude.fromIntegral (jget row))) * 0.5) * height))))) (hoisted_N77452))
            Control.Monad.void (GDGameLayer.updateGDObject ((jget layer)) (0 :: Int64))
        jpure (True)


-- throws Exception
linkIsometric :: GDInstruction.GDInstruction -> IO (Bool)
linkIsometric data_ = do
    javaCatchReturn $ do
        width <- (GDInstruction.n data_ 3)
        height <- (GDInstruction.n data_ 4)
        when (Prelude.not (((width > ((0 :: Double))) && (height > ((0 :: Double)))))) $ do
            javaReturn (False :: Bool)
        hoisted_N77880 <- (GDInstruction.p data_ 5)
        diagonal <- jpure (((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower (hoisted_N77880)) || (Prelude.map Data.Char.toLower "true" == Prelude.map Data.Char.toLower (jio (GDInstruction.p data_ 5)))))
        neighbors <- (ArrayList.new_)
        hoisted_N78052 <- (GDInstruction.p data_ 1)
        Control.Monad.void (GDInstruction.collect data_ (hoisted_N78052) (jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selection))
        hoisted_N78126 <- (GDInstruction.p data_ 2)
        Control.Monad.void (GDInstruction.collect data_ (hoisted_N78126) neighbors)
        jpure ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \source -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget source))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            jpure (neighbors) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \neighbor -> javaIteration (pure ()) $ do
                when (((jget source) == (jget neighbor)) || (jio (GDGameLayer.isDestroyed ((jget neighbor))))) $ do
                    throwIO JavaContinue
                hoisted_N78324 <- (GDObject.x ((jget ((jget source)).gdObject)))
                hoisted_N78354 <- (GDObject.x ((jget ((jget neighbor)).gdObject)))
                x <- jpure ((Prelude.fromIntegral (Prelude.abs (jint (hoisted_N78324 - hoisted_N78354)))))
                hoisted_N78445 <- (GDObject.y ((jget ((jget source)).gdObject)))
                hoisted_N78475 <- (GDObject.y ((jget ((jget neighbor)).gdObject)))
                y <- jpure ((Prelude.fromIntegral (Prelude.abs (jint (hoisted_N78445 - hoisted_N78475)))))
                (GDLinkedGrid.inCell (x - (width * 0.5)) (y - (height * 0.5)) (width) (height)) >>= \javaGuardValue_ -> when (javaGuardValue_ || ((diagonal && (((jio (GDLinkedGrid.inCell (x - width) (y) (width) (height))) || (jio (GDLinkedGrid.inCell (x) (y - height) (width) (height)))))))) $ do
                    Control.Monad.void (GDInstruction.link (jget source) (jget neighbor))
        jpure (True)


inCell :: Double -> Double -> Double -> Double -> IO (Bool)
inCell !x !y !width !height = do
        jpure (((((Prelude.abs x) / width) + ((Prelude.abs y) / height)) < 0.5))

-- Java nested class GDLinkedGridNode: move it to its own module GDLinkedGridNode
-- Java nested class Motion: move it to its own module Motion

