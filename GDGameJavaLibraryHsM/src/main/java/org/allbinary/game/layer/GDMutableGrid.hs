{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDMutableGrid where

import Prelude hiding (id)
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
import qualified GDWorldImage -- same package or java.lang
import qualified GDGameLayer -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Arrays -- java.util.Arrays
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data GDMutableGrid = GDMutableGrid
    { header_ :: JavaHeader
    , columns :: IORef (Int)
    , rows :: IORef (Int)
    , size :: IORef (Int)
    , stride :: IORef (Int)
    , ids :: IORef (JavaArray (Int))
    , source :: IORef (JavaArray (Int))
    , picture :: IORef (JavaArray (Int))
    , solid :: IORef (JavaArray (Bool))
    , bounds :: IORef (JavaArray (Int))
    }

instance JavaNull GDMutableGrid where
    javaNull = javaNullRecord "GDMutableGrid"

instance JavaEquals GDMutableGrid where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDMutableGrid where
    (==) = jrecordEquals

instance JavaObjectClass GDMutableGrid where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDMutableGrid"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "columns" GDMutableGrid a where
    jfieldOf object = object.columns

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "rows" GDMutableGrid a where
    jfieldOf object = object.rows

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "size" GDMutableGrid a where
    jfieldOf object = object.size

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "stride" GDMutableGrid a where
    jfieldOf object = object.stride

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "ids" GDMutableGrid a where
    jfieldOf object = object.ids

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "source" GDMutableGrid a where
    jfieldOf object = object.source

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "picture" GDMutableGrid a where
    jfieldOf object = object.picture

instance (a ~ (JavaArray (Bool))) => JavaFieldOf.JFieldOf "solid" GDMutableGrid a where
    jfieldOf object = object.solid

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "bounds" GDMutableGrid a where
    jfieldOf object = object.bounds

eMPTY :: GDMutableGrid
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDMutableGrid
newRecord_ = do
    header_ <- newJavaHeader
    columns <- newIORef 0
    rows <- newIORef 0
    size <- newIORef 0
    stride <- newIORef 0
    ids <- newIORef javaNull
    source <- newIORef javaNull
    picture <- newIORef javaNull
    solid <- newIORef javaNull
    bounds <- newIORef javaNull
    let this = GDMutableGrid header_ columns rows size stride ids source picture solid bounds
    jregisterLevel header_ this
    jregisterMethod header_ "copyCell" (\() -> copyCell_impl this)
    jregisterMethod header_ "rebuild" (\() -> rebuild_impl this)
    jregisterMethod header_ "at" (\() -> at_impl this)
    jregisterMethod header_ "id" (\() -> id_impl this)
    jregisterMethod header_ "set" (\() -> set_impl this)
    jregisterMethod header_ "snap" (\() -> snap_impl this)
    pure this

initFields_ :: GDMutableGrid -> IO ()
initFields_ this = do
    jset this.ids ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.source ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.picture ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.solid ((jnewArray (0) False :: JavaArray (Bool)))
    jset this.bounds ((jnewArray (0) 0 :: JavaArray (Int)))
    pure ()

new_ :: IO GDMutableGrid
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDMutableGrid -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()

new_7 :: GDGameLayer.GDGameLayer -> String -> Int -> Int -> Int -> String -> String -> IO GDMutableGrid
new_7 map resource columns rows size cells collision = do
    this <- newRecord_
    init_7 this map resource columns rows size cells collision
    pure this

init_7 :: GDMutableGrid -> GDGameLayer.GDGameLayer -> String -> Int -> Int -> Int -> String -> String -> IO ()
init_7 this map resource columns rows size cells collision = do
        initFields_ this
        jset (this).columns (columns)
        jset (this).rows (rows)
        jset (this).size (size)
        image <- (GDWorldImage.load resource)
        assignedValue <- (Image.getWidth image)
        jset (this).stride (assignedValue)
        hoisted_N66340 <- jpure ((jget (this).stride))
        hoisted_N66355 <- (Image.getHeight image)
        jset (this).source ((jnewArray ((jint (hoisted_N66340 * hoisted_N66355))) 0 :: JavaArray (Int)))
        hoisted_N66402 <- jpure ((jget (this).source))
        hoisted_N66423 <- jpure ((jget (this).stride))
        hoisted_N66448 <- jpure ((jget (this).stride))
        hoisted_N66463 <- (Image.getHeight image)
        Control.Monad.void (Image.getRGB image hoisted_N66402 0 hoisted_N66423 0 0 hoisted_N66448 (hoisted_N66463))
        hoisted_N66534 <- jpure ((jget (this).stride))
        hoisted_N66568 <- (Image.getHeight image)
        jset (this).solid ((jnewArray ((jint ((jidiv hoisted_N66534 size) * ((jidiv hoisted_N66568 size))))) False :: JavaArray (Bool)))
        (pure (jstringSplit collision ",")) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \token -> javaIteration (pure ()) $ do
            when (Prelude.not (Prelude.null (jstringTrim (jget token)))) $ do
                hoisted_N66707 <- jpure ((jget (this).solid))
                hoisted_N66667 <- (jparseInt (jstringTrim (jget token)))
                jsetIndex hoisted_N66707 (hoisted_N66667) (True)
        jset (this).picture ((jnewArray ((jint ((jint ((jint (columns * rows)) * size)) * size))) 0 :: JavaArray (Int)))
        tokens <- (pure (jstringSplit cells ","))
        when ((jlength tokens) /= (jint (columns * rows))) $ do
            javaThrow ((JavaException "IllegalArgumentException" "Bad grid length"))
        jset (this).ids ((jnewArray ((jlength tokens)) 0 :: JavaArray (Int)))
        forM_ [0 .. (jlength (jget (this).ids)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N67141 <- jpure ((jget (this).ids))
            assignedValue <- (jparseInt (jindex tokens (i)))
            jsetIndex hoisted_N67141 (i) (assignedValue)
            Control.Monad.void (GDMutableGrid.copyCell this i)
        Control.Monad.void (GDMutableGrid.rebuild this map)
        pure ()


copyCell :: (JavaObjectClass this_) => this_ -> Int -> IO (())
copyCell object_ a1 = jmethod object_ "copyCell" (\() -> (copyCell_impl (javaCast object_ :: GDMutableGrid))) () a1

copyCell_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
copyCell_super object_ a1 = (copyCell_impl (javaCast object_ :: GDMutableGrid)) a1

copyCell_impl :: GDMutableGrid -> Int -> IO (())
copyCell_impl this !at = do
        id <- jpure ((jindex ((jget (this).ids)) (at)))
        across <- jpure ((jidiv (jget (this).stride) (jget (this).size)))
        from <- jpure ((jint (((jint ((jint ((jidiv id across) * (jget (this).stride))) + (jirem id across)))) * (jget (this).size))))
        width <- jpure ((jint ((jget (this).columns) * (jget (this).size))))
        to <- jpure ((jint (((jint ((jint ((jidiv at (jget (this).columns)) * width)) + (jirem at (jget (this).columns))))) * (jget (this).size))))
        forM_ [0 .. (jget (this).size) - 1] $ \y -> javaIteration (pure ()) $ do
            if (id < 0) then do
                Control.Monad.void (Arrays.fill (jget (this).picture) (jint (to + (jint (y * width)))) (jint ((jint (to + (jint (y * width)))) + (jget (this).size))) 0)
            else do
                Control.Monad.void (jarraycopy (jget (this).source) (jint (from + (jint (y * (jget (this).stride))))) (jget (this).picture) (jint (to + (jint (y * width)))) (jget (this).size))
        pure ()


rebuild :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
rebuild object_ a1 = jmethod object_ "rebuild" (\() -> (rebuild_impl (javaCast object_ :: GDMutableGrid))) () a1

rebuild_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
rebuild_super object_ a1 = (rebuild_impl (javaCast object_ :: GDMutableGrid)) a1

rebuild_impl :: GDMutableGrid -> GDGameLayer.GDGameLayer -> IO (())
rebuild_impl this map = do
        Control.Monad.void (GDWorldImage.setFrame ((jindex ((jget (map).worldImage)) (0))) (jget (this).picture))
        rectangles <- jpure ((jnewArray ((jint ((jlength (jget (this).ids)) * 4))) 0 :: JavaArray (Int)))
        used <- newIORef =<< jpure (0 :: Int)
        forM_ [0 .. (jlength (jget (this).ids)) - 1] $ \i -> javaIteration (pure ()) $ do
            id <- jpure ((jindex ((jget (this).ids)) (i)))
            when ((id < 0) || (Prelude.not (jindex ((jget (this).solid)) (id)))) $ do
                throwIO JavaContinue
            x <- jpure ((jirem i (jget (this).columns)))
            y <- jpure ((jidiv i (jget (this).columns)))
            left <- jpure ((jidiv (jint (x * (jget ((jget (map).gdObject)).width))) (jget (this).columns)))
            top <- jpure ((jidiv (jint (y * (jget ((jget (map).gdObject)).height))) (jget (this).rows)))
            hoisted_N69137 <- jpure (rectangles)
            hoisted_N69122 <- jpure ((jpostIncrement used (jint . (+ 1))))
            jsetIndex hoisted_N69137 (hoisted_N69122) (left)
            hoisted_N69186 <- jpure (rectangles)
            hoisted_N69171 <- jpure ((jpostIncrement used (jint . (+ 1))))
            jsetIndex hoisted_N69186 (hoisted_N69171) (top)
            hoisted_N69235 <- jpure (rectangles)
            hoisted_N69220 <- jpure ((jpostIncrement used (jint . (+ 1))))
            jsetIndex hoisted_N69235 (hoisted_N69220) ((jint ((jidiv (jint (((jint (x + 1))) * (jget ((jget (map).gdObject)).width))) (jget (this).columns)) - left)))
            hoisted_N69373 <- jpure (rectangles)
            hoisted_N69358 <- jpure ((jpostIncrement used (jint . (+ 1))))
            jsetIndex hoisted_N69373 (hoisted_N69358) ((jint ((jidiv (jint (((jint (y + 1))) * (jget ((jget (map).gdObject)).height))) (jget (this).rows)) - top)))
        assignedValue <- (Arrays.copyOf rectangles (jget used))
        jset (this).bounds (assignedValue)
        assignedValue <- (Arrays.copyOf (jget (this).bounds) (jlength (jget (this).bounds)))
        jset (map).tileSurfaces (assignedValue)
        forM_ [0, 0 + (4) .. (jget used) - 1] $ \r -> javaIteration (pure ()) $ do
            jsetIndex ((jget (map).tileSurfaces)) ((jint (r + 2))) ((jint ((jindex ((jget (map).tileSurfaces)) ((jint (r + 2)))) + (jindex ((jget (map).tileSurfaces)) (r)))))
            jsetIndex ((jget (map).tileSurfaces)) ((jint (r + 3))) ((jint ((jindex ((jget (map).tileSurfaces)) ((jint (r + 3)))) + (jindex ((jget (map).tileSurfaces)) ((jint (r + 1)))))))
        pure ()


at :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Int)
at object_ a1 a2 = jmethod object_ "at" (\() -> (at_impl (javaCast object_ :: GDMutableGrid))) () a1 a2

at_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Int)
at_super object_ a1 a2 = (at_impl (javaCast object_ :: GDMutableGrid)) a1 a2

at_impl :: GDMutableGrid -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Int)
at_impl this map cursor = do
    javaCatchReturn $ do
        hoisted_N70086 <- (GDObject.centerX ((jget (cursor).gdObject)))
        hoisted_N70116 <- (GDObject.x ((jget (map).gdObject)))
        x <- jpure ((jint (hoisted_N70086 - hoisted_N70116)))
        hoisted_N70182 <- (GDObject.centerY ((jget (cursor).gdObject)))
        hoisted_N70212 <- (GDObject.y ((jget (map).gdObject)))
        y <- jpure ((jint (hoisted_N70182 - hoisted_N70212)))
        when ((((x < 0) || (y < 0)) || (x >= (jget ((jget (map).gdObject)).width))) || (y >= (jget ((jget (map).gdObject)).height))) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint ((jint (((jidiv (jint (y * (jget (this).rows))) (jget ((jget (map).gdObject)).height))) * (jget (this).columns))) + (jidiv (jint (x * (jget (this).columns))) (jget ((jget (map).gdObject)).width))))) :: Int32) :: Int))


id :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
id object_ a1 = jmethod object_ "id" (\() -> (id_impl (javaCast object_ :: GDMutableGrid))) () a1

id_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
id_super object_ a1 = (id_impl (javaCast object_ :: GDMutableGrid)) a1

id_impl :: GDMutableGrid -> Int -> IO (Int)
id_impl this !cell = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((if ((cell < 0) || (cell >= (jlength (jget (this).ids)))) then (Prelude.negate 1) else (jindex ((jget (this).ids)) (cell)))) :: Int32) :: Int))


set :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (())
set object_ a1 a2 a3 = jmethod object_ "set" (\() -> (set_impl (javaCast object_ :: GDMutableGrid))) () a1 a2 a3

set_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (())
set_super object_ a1 a2 a3 = (set_impl (javaCast object_ :: GDMutableGrid)) a1 a2 a3

set_impl :: GDMutableGrid -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (())
set_impl this map !cell !value = do
    javaCatchReturn $ do
        when (((((cell < 0) || (cell >= (jlength (jget (this).ids)))) || (value < (Prelude.negate 1))) || (value >= (jlength (jget (this).solid)))) || ((jindex ((jget (this).ids)) (cell)) == value)) $ do
            javaReturn (())
        jsetIndex ((jget (this).ids)) (cell) (value)
        Control.Monad.void (GDMutableGrid.copyCell this cell)
        Control.Monad.void (GDMutableGrid.rebuild this map)
    pure ()


-- throws Exception
snap :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> Int -> IO (())
snap object_ a1 a2 a3 = jmethod object_ "snap" (\() -> (snap_impl (javaCast object_ :: GDMutableGrid))) () a1 a2 a3

snap_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> Int -> IO (())
snap_super object_ a1 a2 a3 = (snap_impl (javaCast object_ :: GDMutableGrid)) a1 a2 a3

snap_impl :: GDMutableGrid -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> Int -> IO (())
snap_impl this map cursor !cell = do
    javaCatchReturn $ do
        when (cell < 0) $ do
            javaReturn (())
        hoisted_N71309 <- (GDObject.x ((jget (map).gdObject)))
        x <- jpure ((jint (hoisted_N71309 + (jidiv (jint (((jint ((jint (2 * ((jirem cell (jget (this).columns))))) + 1))) * (jget ((jget (map).gdObject)).width))) ((jint (2 * (jget (this).columns))))))))
        hoisted_N71511 <- (GDObject.y ((jget (map).gdObject)))
        y <- jpure ((jint (hoisted_N71511 + (jidiv (jint (((jint ((jint (2 * ((jidiv cell (jget (this).columns))))) + 1))) * (jget ((jget (map).gdObject)).height))) ((jint (2 * (jget (this).rows))))))))
        hoisted_N71731 <- jpure ((jget ((jget (cursor).gdObject)).width))
        hoisted_N71788 <- jpure ((jget ((jget (cursor).gdObject)).height))
        hoisted_N71826 <- (GDGameLayer.getZP cursor)
        Control.Monad.void (GDGameLayer.setPosition cursor (jint (x - (jidiv hoisted_N71731 2))) (jint (y - (jidiv hoisted_N71788 2))) (hoisted_N71826))
        Control.Monad.void (GDGameLayer.updateGDObject cursor (0 :: Int64))
    pure ()


