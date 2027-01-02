{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.init
module GDSwtPointer (module GDSwtPointer, module GDPointer) where

import GDPointer hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, watchButtons, watchButtons_super, watchButtons_impl, track, track_super, track_impl, updateCursor, updateCursor_super, updateCursor_impl, updateShells, updateShells_super, updateShells_impl, hiddenCursor, hiddenCursor_super, hiddenCursor_impl, tracking)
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
import qualified Class
import qualified JavaForEach
import qualified Runnable -- same package or java.lang
import qualified Class -- same package or java.lang
import qualified EclipseDevice -- same package or java.lang
import qualified Decorations -- same package or java.lang
import qualified Widget -- same package or java.lang
import qualified Item -- same package or java.lang
import qualified GDPointer -- org.allbinary.game.layout.GDPointer
import qualified SWT -- org.eclipse.swt.SWT
import qualified Cursor -- org.eclipse.swt.graphics.Cursor
import qualified ImageData -- org.eclipse.swt.graphics.ImageData
import qualified PaletteData -- org.eclipse.swt.graphics.PaletteData
import qualified EclipseDisplay -- org.eclipse.swt.widgets.EclipseDisplay
import qualified EclipseEvent -- org.eclipse.swt.widgets.EclipseEvent
import qualified Listener -- org.eclipse.swt.widgets.Listener
import qualified Shell -- org.eclipse.swt.widgets.Shell

default (Int, Int64, Double)

data GDSwtPointer = GDSwtPointer
    { header_ :: JavaHeader
    , base :: GDPointer.GDPointer
    , tracking :: IORef (Bool)
    }

instance JavaNull GDSwtPointer where
    javaNull = javaNullRecord "GDSwtPointer"

instance JavaEquals GDSwtPointer where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSwtPointer where
    (==) = jrecordEquals

instance JavaObjectClass GDSwtPointer where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.init.GDSwtPointer"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDPointer.GDPointer) a => JavaFieldOf.JFieldOf n GDSwtPointer a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "tracking" GDSwtPointer a where
    jfieldOf object = object.tracking

newRecord_ :: IO GDSwtPointer
newRecord_ = do
    base <- GDPointer.newRecord_
    let header_ = base.header_
    tracking <- newIORef False
    let this = GDSwtPointer header_ base tracking
    jregisterLevel header_ this
    jregisterMethod header_ "watchButtons" (\() -> watchButtons_impl this)
    jregisterMethod header_ "track" (\() -> track_impl this)
    jregisterMethod header_ "updateCursor" (\() -> updateCursor_impl this)
    jregisterMethod header_ "updateShells" (\() -> updateShells_impl this)
    jregisterMethod header_ "hiddenCursor" (\() -> hiddenCursor_impl this)
    pure this

initFields_ :: GDSwtPointer -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDSwtPointer
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDSwtPointer -> IO ()
init_ this = do
    GDPointer.init_ this.base
    initFields_ this


watchButtons :: (JavaObjectClass this_) => this_ -> IO (())
watchButtons object_ = jmethod object_ "watchButtons" (\() -> (watchButtons_impl (javaCast object_ :: GDSwtPointer))) ()

watchButtons_super :: (JavaObjectClass this_) => this_ -> IO (())
watchButtons_super object_ = (watchButtons_impl (javaCast object_ :: GDSwtPointer))

watchButtons_impl :: GDSwtPointer -> IO (())
watchButtons_impl this = do
    javaCatchReturn $ do
        display <- (EclipseDisplay.getDefault)
        (EclipseDisplay.isDisposed display) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        Control.Monad.void (EclipseDisplay.asyncExec display (jio (jnewInterfaceObject Runnable.registerInterface_ Runnable.fromHeader_ >>= anonymousGDSwtPointer0_ this display)))
    pure ()


track :: (JavaObjectClass this_) => this_ -> EclipseDisplay.EclipseDisplay -> IO (())
track object_ a1 = jmethod object_ "track" (\() -> (track_impl (javaCast object_ :: GDSwtPointer))) () a1

track_super :: (JavaObjectClass this_) => this_ -> EclipseDisplay.EclipseDisplay -> IO (())
track_super object_ a1 = (track_impl (javaCast object_ :: GDSwtPointer)) a1

track_impl :: GDSwtPointer -> EclipseDisplay.EclipseDisplay -> IO (())
track_impl this display = do
    javaCatchReturn $ do
        readIORef (this).tracking >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (EclipseDisplay.isDisposed display))) $ do
            javaReturn (())
        jset (this).tracking (True)
        hoisted_N66230 <- jpure (SWT.mouseDown)
        Control.Monad.void (EclipseDisplay.addFilter display (hoisted_N66230) (jio (jnewInterfaceObject Listener.registerInterface_ Listener.fromHeader_ >>= anonymousGDSwtPointer1_ this)))
    pure ()


updateCursor :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
updateCursor object_ a1 = jmethod object_ "updateCursor" (\() -> (updateCursor_impl (javaCast object_ :: GDSwtPointer))) () a1

updateCursor_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
updateCursor_super object_ a1 = (updateCursor_impl (javaCast object_ :: GDSwtPointer)) a1

updateCursor_impl :: GDSwtPointer -> Bool -> IO (())
updateCursor_impl this !show = do
    javaCatchReturn $ do
        display <- (EclipseDisplay.getDefault)
        (EclipseDisplay.isDisposed display) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        Control.Monad.void (EclipseDisplay.asyncExec display (jio (jnewInterfaceObject Runnable.registerInterface_ Runnable.fromHeader_ >>= anonymousGDSwtPointer2_ this display show)))
    pure ()


updateShells :: (JavaObjectClass this_) => this_ -> EclipseDisplay.EclipseDisplay -> Bool -> IO (())
updateShells object_ a1 a2 = jmethod object_ "updateShells" (\() -> (updateShells_impl (javaCast object_ :: GDSwtPointer))) () a1 a2

updateShells_super :: (JavaObjectClass this_) => this_ -> EclipseDisplay.EclipseDisplay -> Bool -> IO (())
updateShells_super object_ a1 a2 = (updateShells_impl (javaCast object_ :: GDSwtPointer)) a1 a2

updateShells_impl :: GDSwtPointer -> EclipseDisplay.EclipseDisplay -> Bool -> IO (())
updateShells_impl this display !show = do
        key <- (Class.getName ((JavaClass "GDSwtPointer")))
        (EclipseDisplay.getShells display) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \shell -> javaIteration (pure ()) $ do
            (Shell.isDisposed ((jget shell))) >>= \javaGuardValue_ -> when (javaGuardValue_ || ((jio (Shell.getParent ((jget shell)))) /= javaNull)) $ do
                throwIO JavaContinue
            if show then do
                when (javaInstanceOf (jio (Shell.getData_j1 ((jget shell)) key)) "Cursor") $ do
                    hoisted_N67288 <- (Shell.getData_j1 ((jget shell)) (jconcatStrings [(key), (".original")]))
                    Control.Monad.void (Shell.setCursor_j1 ((jget shell)) (javaCast hoisted_N67288 :: Cursor.Cursor))
            else do
                when (Prelude.not ((javaInstanceOf (jio (Shell.getData_j1 ((jget shell)) key)) "Cursor"))) $ do
                    hoisted_N66946 <- (GDSwtPointer.hiddenCursor this display (jget shell))
                    Control.Monad.void (Shell.setData_j2 ((jget shell)) key (hoisted_N66946))
                (Shell.getCursor ((jget shell))) >>= \javaGuardValue_ -> when ((jtoObject javaGuardValue_) /= (jtoObject (jio (Shell.getData_j1 ((jget shell)) key)))) $ do
                    hoisted_N67102 <- (Shell.getCursor ((jget shell)))
                    Control.Monad.void (Shell.setData_j2 ((jget shell)) (jconcatStrings [(key), (".original")]) (hoisted_N67102))
                    hoisted_N67152 <- (Shell.getData_j1 ((jget shell)) key)
                    Control.Monad.void (Shell.setCursor_j1 ((jget shell)) (javaCast hoisted_N67152 :: Cursor.Cursor))
        pure ()


hiddenCursor :: (JavaObjectClass this_) => this_ -> EclipseDisplay.EclipseDisplay -> Shell.Shell -> IO (Cursor.Cursor)
hiddenCursor object_ a1 a2 = jmethod object_ "hiddenCursor" (\() -> (hiddenCursor_impl (javaCast object_ :: GDSwtPointer))) () a1 a2

hiddenCursor_super :: (JavaObjectClass this_) => this_ -> EclipseDisplay.EclipseDisplay -> Shell.Shell -> IO (Cursor.Cursor)
hiddenCursor_super object_ a1 a2 = (hiddenCursor_impl (javaCast object_ :: GDSwtPointer)) a1 a2

hiddenCursor_impl :: GDSwtPointer -> EclipseDisplay.EclipseDisplay -> Shell.Shell -> IO (Cursor.Cursor)
hiddenCursor_impl this display shell = do
        hoisted_N67525 <- (PaletteData.new_3 0xff0000 0xff00 0xff)
        image <- (ImageData.new_4 16 16 24 (hoisted_N67525))
        jset (image).alphaData ((jnewArray (256) 0 :: JavaArray (Int8)))
        hidden <- (Cursor.new_4 (javaCast display) image 0 0)
        hoisted_N67732 <- jpure (SWT.dispose)
        Control.Monad.void (Shell.addListener shell (hoisted_N67732) (jio (jnewInterfaceObject Listener.registerInterface_ Listener.fromHeader_ >>= anonymousGDSwtPointer3_ this hidden)))
        jpure (hidden)


-- Java anonymous class new Runnable() {...}
anonymousGDSwtPointer0_ (this :: GDSwtPointer) (display :: EclipseDisplay.EclipseDisplay) (anonymous_ :: Runnable.Runnable) = do
    jregisterMethod (jheaderOf anonymous_) "run" (\() -> anonymousGDSwtPointer0_run this display anonymous_)
    pure anonymous_

anonymousGDSwtPointer0_run (this :: GDSwtPointer) (display :: EclipseDisplay.EclipseDisplay) (anonymous_ :: Runnable.Runnable) = ( do
                Control.Monad.void (GDSwtPointer.track this display)
                pure ()
 ) :: IO (())

-- Java anonymous class new Listener() {...}
anonymousGDSwtPointer1_ (this :: GDSwtPointer) (anonymous_ :: Listener.Listener) = do
    jregisterMethod (jheaderOf anonymous_) "handleEvent" (\() -> anonymousGDSwtPointer1_handleEvent this anonymous_)
    pure anonymous_

anonymousGDSwtPointer1_handleEvent (this :: GDSwtPointer) (anonymous_ :: Listener.Listener) (event :: EclipseEvent.EclipseEvent) = ( do
                Control.Monad.void (GDPointer.recordButton this (jget (event).button))
                pure ()
 ) :: IO (())

-- Java anonymous class new Runnable() {...}
anonymousGDSwtPointer2_ (this :: GDSwtPointer) (display :: EclipseDisplay.EclipseDisplay) (show :: Bool) (anonymous_ :: Runnable.Runnable) = do
    jregisterMethod (jheaderOf anonymous_) "run" (\() -> anonymousGDSwtPointer2_run this display show anonymous_)
    pure anonymous_

anonymousGDSwtPointer2_run (this :: GDSwtPointer) (display :: EclipseDisplay.EclipseDisplay) (show :: Bool) (anonymous_ :: Runnable.Runnable) = ( do
                Control.Monad.void (GDSwtPointer.updateShells this display show)
                pure ()
 ) :: IO (())

-- Java anonymous class new Listener() {...}
anonymousGDSwtPointer3_ (this :: GDSwtPointer) (hidden :: Cursor.Cursor) (anonymous_ :: Listener.Listener) = do
    jregisterMethod (jheaderOf anonymous_) "handleEvent" (\() -> anonymousGDSwtPointer3_handleEvent this hidden anonymous_)
    pure anonymous_

anonymousGDSwtPointer3_handleEvent (this :: GDSwtPointer) (hidden :: Cursor.Cursor) (anonymous_ :: Listener.Listener) (event :: EclipseEvent.EclipseEvent) = ( do
                Control.Monad.void (Cursor.dispose hidden)
                pure ()
 ) :: IO (())

