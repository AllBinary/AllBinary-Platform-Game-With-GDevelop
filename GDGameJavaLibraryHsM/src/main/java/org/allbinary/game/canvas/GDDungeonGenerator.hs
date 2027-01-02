{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDDungeonGenerator where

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
import qualified GDInstructionOperands -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDExtensionObjectList -- same package or java.lang
import qualified GDInstruction -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified GDUtil -- same package or java.lang
import qualified HashSet -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashMap -- java.util.HashMap
import qualified Random -- java.util.Random
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject

default (Int, Int64, Double)

data GDDungeonGenerator = GDDungeonGenerator
    { header_ :: JavaHeader
    , random :: IORef (Random.Random)
    , width :: IORef (Int)
    , height :: IORef (Int)
    , tiles :: IORef (JavaArray (Int))
    , rooms :: IORef (ArrayList.ArrayList)
    , steps :: IORef (Int)
    , restarts :: IORef (Int)
    }

instance JavaNull GDDungeonGenerator where
    javaNull = javaNullRecord "GDDungeonGenerator"

instance JavaEquals GDDungeonGenerator where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDDungeonGenerator where
    (==) = jrecordEquals

instance JavaObjectClass GDDungeonGenerator where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDDungeonGenerator"

instance (a ~ (Random.Random)) => JavaFieldOf.JFieldOf "random" GDDungeonGenerator a where
    jfieldOf object = object.random

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDDungeonGenerator a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" GDDungeonGenerator a where
    jfieldOf object = object.height

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "tiles" GDDungeonGenerator a where
    jfieldOf object = object.tiles

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "rooms" GDDungeonGenerator a where
    jfieldOf object = object.rooms

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "steps" GDDungeonGenerator a where
    jfieldOf object = object.steps

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "restarts" GDDungeonGenerator a where
    jfieldOf object = object.restarts

cORRIDOR :: Int
cORRIDOR = (Prelude.negate 1)

fLOOR :: Int
fLOOR = (Prelude.negate 2)

mAX_CELLS :: Int
mAX_CELLS = 65536

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDDungeonGenerator
newRecord_ = do
    header_ <- newJavaHeader
    random <- newIORef javaNull
    width <- newIORef 0
    height <- newIORef 0
    tiles <- newIORef javaNull
    rooms <- newIORef javaNull
    steps <- newIORef 0
    restarts <- newIORef 0
    let this = GDDungeonGenerator header_ random width height tiles rooms steps restarts
    jregisterLevel header_ this
    jregisterMethod header_ "range" (\() -> range_impl this)
    jregisterMethod header_ "free" (\() -> free_impl this)
    jregisterMethod header_ "rooms" (\() -> rooms_Method_impl this)
    jregisterMethod header_ "join" (\() -> join_impl this)
    jregisterMethod header_ "cave" (\() -> cave_impl this)
    jregisterMethod header_ "neighbors" (\() -> neighbors_impl this)
    jregisterMethod header_ "entrance" (\() -> entrance_impl this)
    pure this

initFields_ :: GDDungeonGenerator -> IO ()
initFields_ this = do
    jset this.rooms =<< (ArrayList.new_)
    pure ()

new_3 :: Int -> Int -> Random.Random -> IO GDDungeonGenerator
new_3 width height random = do
    this <- newRecord_
    init_3 this width height random
    pure this

init_3 :: GDDungeonGenerator -> Int -> Int -> Random.Random -> IO ()
init_3 this width height random = do
        initFields_ this
        when (((width < 3) || (height < 3)) || (width > (jidiv GDDungeonGenerator.mAX_CELLS height))) $ do
            javaThrow ((JavaException "IllegalArgumentException" "Invalid dungeon grid"))
        jset (this).width (width)
        jset (this).height (height)
        jset (this).tiles ((jnewArray ((jint (width * height))) 0 :: JavaArray (Int)))
        jset (this).random (random)
        pure ()


range :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
range object_ a1 a2 = jmethod object_ "range" (\() -> (range_impl (javaCast object_ :: GDDungeonGenerator))) () a1 a2

range_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
range_super object_ a1 a2 = (range_impl (javaCast object_ :: GDDungeonGenerator)) a1 a2

range_impl :: GDDungeonGenerator -> Int -> Int -> IO (Int)
range_impl this !min !max = do
        hoisted_N66464 <- (Random.nextInt ((jget (this).random)) (jmax (1) (jint ((jint (max - min)) + 1))))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (min + hoisted_N66464))) :: Int32) :: Int))


free :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (Bool)
free object_ a1 a2 a3 a4 = jmethod object_ "free" (\() -> (free_impl (javaCast object_ :: GDDungeonGenerator))) () a1 a2 a3 a4

free_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (Bool)
free_super object_ a1 a2 a3 a4 = (free_impl (javaCast object_ :: GDDungeonGenerator)) a1 a2 a3 a4

free_impl :: GDDungeonGenerator -> Int -> Int -> Int -> Int -> IO (Bool)
free_impl this !x !y !w !h = do
    javaCatchReturn $ do
        forM_ [(jint (y - 1)) .. (jint (y + h))] $ \row -> javaIteration (pure ()) $ do
            forM_ [(jint (x - 1)) .. (jint (x + w))] $ \col -> javaIteration (pure ()) $ do
                when ((jindex ((jget (this).tiles)) ((jint ((jint (row * (jget (this).width))) + col)))) /= 0) $ do
                    javaReturn (False :: Bool)
        jpure (True)


rooms_Method :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Bool -> Int -> IO (())
rooms_Method object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 = jmethod object_ "rooms" (\() -> (rooms_Method_impl (javaCast object_ :: GDDungeonGenerator))) () a1 a2 a3 a4 a5 a6 a7 a8 a9

rooms_Method_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Bool -> Int -> IO (())
rooms_Method_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 = (rooms_Method_impl (javaCast object_ :: GDDungeonGenerator)) a1 a2 a3 a4 a5 a6 a7 a8 a9

rooms_Method_impl :: GDDungeonGenerator -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Bool -> Int -> IO (())
rooms_Method_impl this !count !minW !maxW !minH !maxH !attempts !thickness !loop_ !extra = do
    javaCatchReturn $ do
        when ((minW > (jint ((jget (this).width) - 2))) || (minH > (jint ((jget (this).height) - 2)))) $ do
            javaReturn (())
        attempt <- newIORef =<< jpure (0 :: Int)
        fix $ \loop -> pure () >>= \() -> when (((jget attempt) < attempts) && ((jio (ArrayList.size ((jget (this).rooms)))) < count)) $ javaIteration (do { jset attempt (jint ((jget attempt) + 1)); loop }) $ do
            w <- (GDDungeonGenerator.range this (jmax (1) (minW)) (jmin (jint ((jget (this).width) - 2)) (maxW)))
            h <- (GDDungeonGenerator.range this (jmax (1) (minH)) (jmin (jint ((jget (this).height) - 2)) (maxH)))
            x <- (GDDungeonGenerator.range this 1 (jint ((jint ((jget (this).width) - w)) - 1)))
            y <- (GDDungeonGenerator.range this 1 (jint ((jint ((jget (this).height) - h)) - 1)))
            (GDDungeonGenerator.free this x y w h) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                throwIO JavaContinue
            Control.Monad.void (ArrayList.add ((jget (this).rooms)) (jarrayFromList [x, y, w, h] :: JavaArray Int))
            forM_ [y .. (jint (y + h)) - 1] $ \row -> javaIteration (pure ()) $ do
                forM_ [x .. (jint (x + w)) - 1] $ \col -> javaIteration (pure ()) $ do
                    hoisted_N67866 <- jpure ((jget (this).tiles))
                    hoisted_N67840 <- jpure ((jget (this).width))
                    assignedValue <- (ArrayList.size ((jget (this).rooms)))
                    jsetIndex hoisted_N67866 ((jint ((jint (row * hoisted_N67840)) + col))) (assignedValue)
        size <- (ArrayList.size ((jget (this).rooms)))
        when (size < 2) $ do
            javaReturn (())
        forM_ [1 .. size - 1] $ \i -> javaIteration (pure ()) $ do
            Control.Monad.void (GDDungeonGenerator.join this (jint (i - 1)) i thickness)
        when (loop_ && (size > 2)) $ do
            Control.Monad.void (GDDungeonGenerator.join this (jint (size - 1)) 0 thickness)
        forM_ [0 .. extra - 1] $ \i -> javaIteration (pure ()) $ do
            start <- (Random.nextInt ((jget (this).random)) size)
            hoisted_N68661 <- (GDDungeonGenerator.range this 1 (jint (size - 1)))
            Control.Monad.void (GDDungeonGenerator.join this start (jirem ((jint (start + hoisted_N68661))) size) thickness)
    pure ()


join :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
join object_ a1 a2 a3 = jmethod object_ "join" (\() -> (join_impl (javaCast object_ :: GDDungeonGenerator))) () a1 a2 a3

join_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
join_super object_ a1 a2 a3 = (join_impl (javaCast object_ :: GDDungeonGenerator)) a1 a2 a3

join_impl :: GDDungeonGenerator -> Int -> Int -> Int -> IO (())
join_impl this !from !to !thickness = do
        hoisted_N69020 <- (ArrayList.get ((jget (this).rooms)) from)
        a <- jpure ((javaCast hoisted_N69020 :: JavaArray (Int)))
        hoisted_N69100 <- (ArrayList.get ((jget (this).rooms)) to)
        b <- jpure ((javaCast hoisted_N69100 :: JavaArray (Int)))
        x <- newIORef =<< jpure ((jint ((jindex a (0)) + (jidiv (jindex a (2)) 2))) :: Int)
        y <- newIORef =<< jpure ((jint ((jindex a (1)) + (jidiv (jindex a (3)) 2))) :: Int)
        targetX <- jpure ((jint ((jindex b (0)) + (jidiv (jindex b (2)) 2))))
        targetY <- jpure ((jint ((jindex b (1)) + (jidiv (jindex b (3)) 2))))
        horizontal <- (Random.nextBoolean ((jget (this).random)))
        size <- jpure ((jmax (1) (jmin (thickness) (jmin (jget (this).width) (jget (this).height)))))
        fix $ \loop -> pure () >>= \() -> when (((jget x) /= targetX) || ((jget y) /= targetY)) $ javaIteration (loop) $ do
            if (((jget x) /= targetX) && ((horizontal || ((jget y) == targetY)))) then do
                jset x ((jint ((jget x) + (if ((jget x) < targetX) then 1 else (Prelude.negate 1)))))
            else do
                jset y ((jint ((jget y) + (if ((jget y) < targetY) then 1 else (Prelude.negate 1)))))
            forM_ [(jmax (1) (jint ((jget y) - (jidiv size 2)))) .. (jmin (jint ((jget (this).height) - 1)) (jint ((jget y) + (jidiv ((jint (size + 1))) 2)))) - 1] $ \row -> javaIteration (pure ()) $ do
                forM_ [(jmax (1) (jint ((jget x) - (jidiv size 2)))) .. (jmin (jint ((jget (this).width) - 1)) (jint ((jget x) + (jidiv ((jint (size + 1))) 2)))) - 1] $ \col -> javaIteration (pure ()) $ do
                    cell <- jpure ((jint ((jint (row * (jget (this).width))) + col)))
                    when ((jindex ((jget (this).tiles)) (cell)) == 0) $ do
                        jsetIndex ((jget (this).tiles)) (cell) (GDDungeonGenerator.cORRIDOR)
            jset (this).steps (jint ((jget (this).steps) + 1))
        pure ()


cave :: (JavaObjectClass this_) => this_ -> Double -> Int -> Int -> IO (())
cave object_ a1 a2 a3 = jmethod object_ "cave" (\() -> (cave_impl (javaCast object_ :: GDDungeonGenerator))) () a1 a2 a3

cave_super :: (JavaObjectClass this_) => this_ -> Double -> Int -> Int -> IO (())
cave_super object_ a1 a2 a3 = (cave_impl (javaCast object_ :: GDDungeonGenerator)) a1 a2 a3

cave_impl :: GDDungeonGenerator -> Double -> Int -> Int -> IO (())
cave_impl this !fraction !brush !border = do
    javaCatchReturn $ do
        margin <- jpure ((jmax (1) (border)))
        when (margin > (jidiv ((jint ((jmin (jget (this).width) (jget (this).height)) - 1))) 2)) $ do
            javaReturn (())
        hoisted_N70931 <- jpure ((jget (this).width))
        hoisted_N70977 <- jpure ((jget (this).height))
        target <- jpure ((jmin (jint (((jint (hoisted_N70931 - (jint (2 * margin))))) * ((jint (hoisted_N70977 - (jint (2 * margin))))))) (jint (Prelude.fromIntegral (jroundd ((jmin (1 :: Double) (fraction)) * ((Prelude.fromIntegral (jlength (jget (this).tiles))))))))))
        frontier <- jpure ((jnewArray ((jlength (jget (this).tiles))) 0 :: JavaArray (Int)))
        queued <- jpure ((jnewArray ((jlength (jget (this).tiles))) False :: JavaArray (Bool)))
        center <- jpure ((jint ((jint ((jidiv (jget (this).height) 2) * (jget (this).width))) + (jidiv (jget (this).width) 2))))
        head <- newIORef =<< jpure (center :: Int)
        jsetIndex frontier (0) ((jget head))
        jsetIndex queued ((jget head)) (True)
        active <- newIORef =<< jpure (1 :: Int)
        carved <- newIORef =<< jpure (0 :: Int)
        retraced <- newIORef =<< jpure (0 :: Int)
        directions <- jpure ((jarrayFromList [1, (Prelude.negate 1), (jget (this).width), (jint (Prelude.negate (jget (this).width)))] :: JavaArray Int))
        size <- jpure ((jmax (1) (jmin (brush) (jmin (jget (this).width) (jget (this).height)))))
        fix $ \loop -> pure () >>= \() -> when (((jget carved) < target) && ((jget active) > 0)) $ javaIteration (loop) $ do
            readIORef retraced >>= \javaGuardValue_ -> when (javaGuardValue_ >= (jint (size * 4))) $ do
                index <- (Random.nextInt ((jget (this).random)) (jget active))
                jset head ((jindex frontier (index)))
                hoisted_N72004 <- jpure (frontier)
                hoisted_N71995 <- jpure (index)
                hoisted_N72034 <- jpure (frontier)
                hoisted_N72019 <- jpure ((jpreIncrement active (jint . Prelude.subtract 1)))
                jsetIndex hoisted_N72004 (hoisted_N71995) ((jindex hoisted_N72034 (hoisted_N72019)))
                when ((jindex ((jget (this).tiles)) ((jget head))) /= 0) $ do
                    throwIO JavaContinue
                jset (this).restarts (jint ((jget (this).restarts) + 1))
            previous <- jpure ((jget carved))
            x <- jpure ((jirem (jget head) (jget (this).width)))
            y <- jpure ((jidiv (jget head) (jget (this).width)))
            forM_ [(jmax (margin) (jint (y - (jidiv size 2)))) .. (jmin (jint ((jget (this).height) - margin)) (jint (y + (jidiv ((jint (size + 1))) 2)))) - 1] $ \row -> javaIteration (pure ()) $ do
                forM_ [(jmax (margin) (jint (x - (jidiv size 2)))) .. (jmin (jint ((jget (this).width) - margin)) (jint (x + (jidiv ((jint (size + 1))) 2)))) - 1] $ \col -> javaIteration (pure ()) $ do
                    cell <- jpure ((jint ((jint (row * (jget (this).width))) + col)))
                    when ((jindex ((jget (this).tiles)) (cell)) /= 0) $ do
                        throwIO JavaContinue
                    jsetIndex ((jget (this).tiles)) (cell) (GDDungeonGenerator.fLOOR)
                    jset carved (jint ((jget carved) + 1))
                    jpure (directions) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \delta -> javaIteration (pure ()) $ do
                        next <- jpure ((jint (cell + (jget delta))))
                        nx <- jpure ((jirem next (jget (this).width)))
                        ny <- jpure ((jidiv next (jget (this).width)))
                        when ((((((Prelude.not (jindex queued (next))) && ((jindex ((jget (this).tiles)) (next)) == 0)) && (nx >= margin)) && (nx < (jint ((jget (this).width) - margin)))) && (ny >= margin)) && (ny < (jint ((jget (this).height) - margin)))) $ do
                            hoisted_N72971 <- jpure (frontier)
                            hoisted_N72956 <- jpure ((jpostIncrement active (jint . (+ 1))))
                            jsetIndex hoisted_N72971 (hoisted_N72956) (next)
                            jsetIndex queued (next) (True)
            jset (this).steps (jint ((jget (this).steps) + 1))
            jset retraced ((if (previous == (jget carved)) then (jint ((jget retraced) + 1)) else 0))
            hoisted_N73654 <- (Random.nextInt ((jget (this).random)) 4)
            next <- jpure ((jint ((jget head) + (jindex directions (hoisted_N73654)))))
            if (((((jirem next (jget (this).width)) < margin) || ((jirem next (jget (this).width)) >= (jint ((jget (this).width) - margin)))) || ((jidiv next (jget (this).width)) < margin)) || ((jidiv next (jget (this).width)) >= (jint ((jget (this).height) - margin)))) then do
                jset head (center)
                jset (this).restarts (jint ((jget (this).restarts) + 1))
            else do
                jset head (next)
    pure ()


neighbors :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
neighbors object_ a1 = jmethod object_ "neighbors" (\() -> (neighbors_impl (javaCast object_ :: GDDungeonGenerator))) () a1

neighbors_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
neighbors_super object_ a1 = (neighbors_impl (javaCast object_ :: GDDungeonGenerator)) a1

neighbors_impl :: GDDungeonGenerator -> Int -> IO (Int)
neighbors_impl this !cell = do
        count <- newIORef =<< jpure (0 :: Int)
        forM_ [(Prelude.negate 1) .. 1] $ \dy -> javaIteration (pure ()) $ do
            forM_ [(Prelude.negate 1) .. 1] $ \dx -> javaIteration (pure ()) $ do
                x <- jpure ((jint ((jirem cell (jget (this).width)) + dx)))
                y <- jpure ((jint ((jidiv cell (jget (this).width)) + dy)))
                when (((((((dx == 0) && (dy == 0))) || (x < 0)) || (y < 0)) || (x >= (jget (this).width))) || (y >= (jget (this).height))) $ do
                    throwIO JavaContinue
                adjacent <- jpure ((jindex ((jget (this).tiles)) ((jint ((jint (y * (jget (this).width))) + x)))))
                when (adjacent /= 0) $ do
                    jset count (jint ((jget count) + 1))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget count)) :: Int32) :: Int))


entrance :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
entrance object_ a1 = jmethod object_ "entrance" (\() -> (entrance_impl (javaCast object_ :: GDDungeonGenerator))) () a1

entrance_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
entrance_super object_ a1 = (entrance_impl (javaCast object_ :: GDDungeonGenerator)) a1

entrance_impl :: GDDungeonGenerator -> Int -> IO (Bool)
entrance_impl this !cell = do
        jpure ((((jindex ((jget (this).tiles)) (cell)) == GDDungeonGenerator.cORRIDOR) && ((((((jindex ((jget (this).tiles)) ((jint (cell - 1)))) > 0) || ((jindex ((jget (this).tiles)) ((jint (cell + 1)))) > 0)) || ((jindex ((jget (this).tiles)) ((jint (cell - (jget (this).width))))) > 0)) || ((jindex ((jget (this).tiles)) ((jint (cell + (jget (this).width))))) > 0)))))


enabled :: String -> IO (Bool)
enabled !value = do
        jpure ((((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower value) || (Prelude.map Data.Char.toLower "true" == Prelude.map Data.Char.toLower value)) || ("1" == value)))


-- throws Exception
generate :: GDInstruction.GDInstruction -> Bool -> HashMap.HashMap -> HashMap.HashMap -> IO (Bool)
generate call !cave objects images = do
    javaCatchReturn $ do
        hoisted_N75455 <- (GDInstruction.n call 1)
        tile <- jpure ((jd2i hoisted_N75455))
        hoisted_N75521 <- (GDInstruction.n call 2)
        width <- jpure ((jd2i hoisted_N75521))
        hoisted_N75587 <- (GDInstruction.n call 3)
        height <- jpure ((jd2i hoisted_N75587))
        when (((((tile <= 0) || (width < 3)) || (height < 3)) || (width > (jidiv GDDungeonGenerator.mAX_CELLS height))) || (tile > (jidiv (2147483647 :: Int) (jmax (width) (height))))) $ do
            javaReturn (False :: Bool)
        map <- (new_3 width height (jget ((jget (javaCast (call) :: GDInstructionOperands.GDInstructionOperands).state)).instanceRandom))
        hoisted_N75996 <- (GDInstruction.p call (if cave then 6 else 8))
        layer <- (GDInstructionOperands.unquote (hoisted_N75996))
        hoisted_N76097 <- (GDInstruction.p call (if cave then 11 else 19))
        clear <- (GDDungeonGenerator.enabled (hoisted_N76097))
        floor <- (GDInstruction.p call 5)
        wall <- (GDInstruction.p call (if cave then 12 else 20))
        when ((Prelude.not (jio (HashMap.containsKey objects floor))) || (((Prelude.not cave) && (Prelude.not (jio (HashMap.containsKey objects (jio (GDInstruction.p call 6)))))))) $ do
            javaReturn (False :: Bool)
        if cave then do
            hoisted_N76856 <- (GDInstruction.n call 8)
            hoisted_N76890 <- (GDInstruction.n call 9)
            hoisted_N76926 <- (GDInstruction.n call 10)
            Control.Monad.void (GDDungeonGenerator.cave map (hoisted_N76856) (jd2i hoisted_N76890) (jd2i hoisted_N76926))
        else do
            hoisted_N76490 <- (GDInstruction.n call 7)
            hoisted_N76526 <- (GDInstruction.n call 9)
            hoisted_N76562 <- (GDInstruction.n call 10)
            hoisted_N76598 <- (GDInstruction.n call 11)
            hoisted_N76634 <- (GDInstruction.n call 12)
            hoisted_N76670 <- (GDInstruction.n call 15)
            hoisted_N76706 <- (GDInstruction.n call 17)
            hoisted_N76756 <- (GDInstruction.p call 16)
            hoisted_N76738 <- (GDDungeonGenerator.enabled (hoisted_N76756))
            hoisted_N76790 <- (GDInstruction.n call 18)
            Control.Monad.void (GDDungeonGenerator.rooms_Method map (jd2i hoisted_N76490) (jd2i hoisted_N76526) (jd2i hoisted_N76562) (jd2i hoisted_N76598) (jd2i hoisted_N76634) (jd2i hoisted_N76670) (jd2i hoisted_N76706) (hoisted_N76738) (jd2i hoisted_N76790))
        hoisted_N76997 <- jpure ((jget (javaCast (call) :: GDInstructionOperands.GDInstructionOperands).scene))
        Control.Monad.void (GDInstructionVariables.set ((jget (javaCast (call) :: GDInstructionOperands.GDInstructionOperands).variables)) (hoisted_N76997) "__DungeonGenerator.StepsTaken" ((jget (map).steps)))
        hoisted_N77091 <- jpure ((jget (javaCast (call) :: GDInstructionOperands.GDInstructionOperands).scene))
        Control.Monad.void (GDInstructionVariables.set ((jget (javaCast (call) :: GDInstructionOperands.GDInstructionOperands).variables)) (hoisted_N77091) "__DungeonGenerator.WalkerRestarts" ((jget (map).restarts)))
        state <- jpure ((jget (javaCast (call) :: GDInstructionOperands.GDInstructionOperands).state))
        (HashSet.add ((jget (state).dungeonLayers)) layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N77328 <- (GDUtil.sceneWindowWidth ((jget (javaCast (call) :: GDInstructionOperands.GDInstructionOperands).util)))
            hoisted_N77404 <- (GDUtil.sceneWindowHeight ((jget (javaCast (call) :: GDInstructionOperands.GDInstructionOperands).util)))
            Control.Monad.void (GDInstructionState.centerWorldView state layer (jidiv ((jint ((jint (width * tile)) - hoisted_N77328))) 2) (jidiv ((jint ((jint (height * tile)) - hoisted_N77404))) 2))
            preview <- (GDInstruction.numericVariable call (jget (javaCast (call) :: GDInstructionOperands.GDInstructionOperands).scene) "ZoomTarget")
            when (preview > ((0 :: Double))) $ do
                Control.Monad.void (GDInstructionState.setCameraZoom state layer (preview))
        forM_ [0 .. (jio (ArrayList.size ((jget (map).rooms)))) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N77642 <- (ArrayList.get ((jget (map).rooms)) i)
            bounds <- jpure ((javaCast hoisted_N77642 :: JavaArray (Int)))
            hoisted_N77756 <- (HashMap.get objects floor)
            hoisted_N77796 <- (HashMap.get images floor)
            room <- (GDDungeonGenerator.place state (javaCast hoisted_N77756 :: GDExtensionObjectList.GDExtensionObjectList) (javaCast hoisted_N77796 :: String) layer (jint (tile * (jindex bounds (0)))) (jint (tile * (jindex bounds (1)))) (jint (tile * (jindex bounds (2)))) (jint (tile * (jindex bounds (3)))))
            hoisted_N78035 <- jpure ((jget (room).gdObject))
            Control.Monad.void (GDInstructionVariables.set ((jget (state).variables)) (hoisted_N78035) "__DungeonGenerator.RoomID" ((jint (i + 1))))
            hoisted_N78129 <- jpure ((jget (room).gdObject))
            Control.Monad.void (GDInstructionVariables.set ((jget (state).variables)) (hoisted_N78129) "__DungeonGenerator.RoomWidth" ((jindex bounds (2))))
            hoisted_N78223 <- jpure ((jget (room).gdObject))
            Control.Monad.void (GDInstructionVariables.set ((jget (state).variables)) (hoisted_N78223) "__DungeonGenerator.RoomHeight" ((jindex bounds (3))))
            hoisted_N78317 <- jpure ((jget (room).gdObject))
            Control.Monad.void (GDInstructionVariables.set ((jget (state).variables)) (hoisted_N78317) "__DungeonGenerator.Visited" (True))
        forM_ [0 .. (jlength (jget (map).tiles)) - 1] $ \cell -> javaIteration (pure ()) $ do
            kind <- jpure ((jindex ((jget (map).tiles)) (cell)))
            when (kind > 0) $ do
                throwIO JavaContinue
            name <- newIORef =<< jpure ("")
            if (kind == GDDungeonGenerator.fLOOR) then do
                jset name (jforceString (floor))
            else if (kind == GDDungeonGenerator.cORRIDOR) then do
                assignedValue <- (GDInstruction.p call 6)
                jset name (assignedValue)
            else (HashMap.containsKey objects wall) >>= \javaGuardValue_ -> if (javaGuardValue_ && ((jio (GDDungeonGenerator.neighbors map cell)) /= 0)) then do
                jset name (jforceString (wall))
            else if ((Prelude.not clear) && (jio (HashMap.containsKey objects (jio (GDInstruction.p call 4))))) then do
                assignedValue <- (GDInstruction.p call 4)
                jset name (assignedValue)
            else do
                throwIO JavaContinue
            hoisted_N79075 <- (HashMap.get objects (jget name))
            hoisted_N79115 <- (HashMap.get images (jget name))
            item <- (GDDungeonGenerator.place state (javaCast hoisted_N79075 :: GDExtensionObjectList.GDExtensionObjectList) (javaCast hoisted_N79115 :: String) layer (jint (tile * ((jirem cell width)))) (jint (tile * ((jidiv cell width)))) tile tile)
            if (kind == GDDungeonGenerator.cORRIDOR) then do
                hoisted_N79562 <- jpure ((jget (item).gdObject))
                hoisted_N79604 <- (GDDungeonGenerator.entrance map cell)
                Control.Monad.void (GDInstructionVariables.set ((jget (state).variables)) (hoisted_N79562) "__DungeonGenerator.IsRoomEntrance" ((if hoisted_N79604 then 1 else 0)))
            else when ((kind == GDDungeonGenerator.fLOOR) && (jio (GDDungeonGenerator.enabled (jio (GDInstruction.p call 13))))) $ do
                hoisted_N79449 <- jpure ((jget (item).gdObject))
                hoisted_N79487 <- (GDDungeonGenerator.neighbors map cell)
                Control.Monad.void (GDInstructionVariables.set ((jget (state).variables)) (hoisted_N79449) "__DungeonGenerator.Neighbors" ((hoisted_N79487)))
        jpure (True)


-- throws Exception
place :: GDInstructionState.GDInstructionState -> GDExtensionObjectList.GDExtensionObjectList -> String -> String -> Int -> Int -> Int -> Int -> IO (GDGameLayer.GDGameLayer)
place state factory !image !layer !x !y !width !height = do
        item <- (GDExtensionObjectList.createSized factory state x y layer width height (if (Prelude.null image) then GDObject.nO_SHARED_FRAME else (jio (GDInstructionState.worldImage state image))))
        Control.Monad.void (GDGameLayer.setTextGeometry item width height)
        assignedValue <- (GDInstructionState.cameraZoom state layer)
        jset (item).viewZoom (assignedValue)
        assignedValue <- (GDInstructionState.cameraLeft state layer)
        jset (item).viewOriginX (assignedValue)
        assignedValue <- (GDInstructionState.cameraTop state layer)
        jset (item).viewOriginY (assignedValue)
        jpure (item)


