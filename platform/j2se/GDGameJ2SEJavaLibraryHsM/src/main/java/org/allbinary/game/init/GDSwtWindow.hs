{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.init
module GDSwtWindow (module GDSwtWindow, module GDWindow) where

import GDWindow hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, watchClose, watchClose_super, watchClose_impl, watch, watch_super, watch_impl, close, close_super, close_impl, closeShells, closeShells_super, closeShells_impl, isWatching)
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
import qualified Runnable -- same package or java.lang
import qualified Widget -- same package or java.lang
import qualified GDProjectEditor -- org.allbinary.game.canvas.GDProjectEditor
import qualified GDWindow -- org.allbinary.game.layout.GDWindow
import qualified SWT -- org.eclipse.swt.SWT
import qualified EclipseDisplay -- org.eclipse.swt.widgets.EclipseDisplay
import qualified EclipseEvent -- org.eclipse.swt.widgets.EclipseEvent
import qualified Listener -- org.eclipse.swt.widgets.Listener
import qualified Shell -- org.eclipse.swt.widgets.Shell

default (Int, Int64, Double)

data GDSwtWindow = GDSwtWindow
    { header_ :: JavaHeader
    , base :: GDWindow.GDWindow
    , isWatching :: IORef (Bool)
    }

instance JavaNull GDSwtWindow where
    javaNull = javaNullRecord "GDSwtWindow"

instance JavaEquals GDSwtWindow where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSwtWindow where
    (==) = jrecordEquals

instance JavaObjectClass GDSwtWindow where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.init.GDSwtWindow"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDWindow.GDWindow) a => JavaFieldOf.JFieldOf n GDSwtWindow a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "isWatching" GDSwtWindow a where
    jfieldOf object = object.isWatching

newRecord_ :: IO GDSwtWindow
newRecord_ = do
    base <- GDWindow.newRecord_
    let header_ = base.header_
    isWatching <- newIORef False
    let this = GDSwtWindow header_ base isWatching
    jregisterLevel header_ this
    jregisterMethod header_ "watchClose" (\() -> watchClose_impl this)
    jregisterMethod header_ "watch" (\() -> watch_impl this)
    jregisterMethod header_ "close" (\() -> close_impl this)
    pure this

initFields_ :: GDSwtWindow -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDSwtWindow
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDSwtWindow -> IO ()
init_ this = do
    GDWindow.init_ this.base
    initFields_ this


watchClose :: (JavaObjectClass this_) => this_ -> IO (())
watchClose object_ = jmethod object_ "watchClose" (\() -> (watchClose_impl (javaCast object_ :: GDSwtWindow))) ()

watchClose_super :: (JavaObjectClass this_) => this_ -> IO (())
watchClose_super object_ = (watchClose_impl (javaCast object_ :: GDSwtWindow))

watchClose_impl :: GDSwtWindow -> IO (())
watchClose_impl this = do
    javaCatchReturn $ do
        display <- (EclipseDisplay.getDefault)
        (EclipseDisplay.isDisposed display) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        Control.Monad.void (EclipseDisplay.asyncExec display (jio (jnewInterfaceObject Runnable.registerInterface_ Runnable.fromHeader_ >>= anonymousGDSwtWindow0_ this display)))
    pure ()


watch :: (JavaObjectClass this_) => this_ -> EclipseDisplay.EclipseDisplay -> IO (())
watch object_ a1 = jmethod object_ "watch" (\() -> (watch_impl (javaCast object_ :: GDSwtWindow))) () a1

watch_super :: (JavaObjectClass this_) => this_ -> EclipseDisplay.EclipseDisplay -> IO (())
watch_super object_ a1 = (watch_impl (javaCast object_ :: GDSwtWindow)) a1

watch_impl :: GDSwtWindow -> EclipseDisplay.EclipseDisplay -> IO (())
watch_impl this display = do
    javaCatchReturn $ do
        readIORef (this).isWatching >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (EclipseDisplay.isDisposed display))) $ do
            javaReturn (())
        jset (this).isWatching (True)
        hoisted_N66140 <- jpure (SWT.close)
        Control.Monad.void (EclipseDisplay.addFilter display (hoisted_N66140) (jio (jnewInterfaceObject Listener.registerInterface_ Listener.fromHeader_ >>= anonymousGDSwtWindow1_ this)))
    pure ()


close :: (JavaObjectClass this_) => this_ -> IO (())
close object_ = jmethod object_ "close" (\() -> (close_impl (javaCast object_ :: GDSwtWindow))) ()

close_super :: (JavaObjectClass this_) => this_ -> IO (())
close_super object_ = (close_impl (javaCast object_ :: GDSwtWindow))

close_impl :: GDSwtWindow -> IO (())
close_impl this = do
    javaCatchReturn $ do
        display <- (EclipseDisplay.getDefault)
        (EclipseDisplay.isDisposed display) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        Control.Monad.void (EclipseDisplay.asyncExec display (jio (jnewInterfaceObject Runnable.registerInterface_ Runnable.fromHeader_ >>= anonymousGDSwtWindow2_ this display)))
    pure ()


closeShells :: EclipseDisplay.EclipseDisplay -> IO (())
closeShells display = do
    javaCatchReturn $ do
        (EclipseDisplay.isDisposed display) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        shells <- (EclipseDisplay.getShells display)
        forM_ [0 .. (jlength shells) - 1] $ \index -> javaIteration (pure ()) $ do
            when ((Prelude.not (jio (Shell.isDisposed ((jindex shells (index)))))) && ((jio (Shell.getParent ((jindex shells (index))))) == javaNull)) $ do
                Control.Monad.void (Shell.dispose ((jindex shells (index))))
    pure ()


-- Java anonymous class new Runnable() {...}
anonymousGDSwtWindow0_ (this :: GDSwtWindow) (display :: EclipseDisplay.EclipseDisplay) (anonymous_ :: Runnable.Runnable) = do
    jregisterMethod (jheaderOf anonymous_) "run" (\() -> anonymousGDSwtWindow0_run this display anonymous_)
    pure anonymous_

anonymousGDSwtWindow0_run (this :: GDSwtWindow) (display :: EclipseDisplay.EclipseDisplay) (anonymous_ :: Runnable.Runnable) = ( do
                Control.Monad.void (GDSwtWindow.watch this display)
                pure ()
 ) :: IO (())

-- Java anonymous class new Listener() {...}
anonymousGDSwtWindow1_ (this :: GDSwtWindow) (anonymous_ :: Listener.Listener) = do
    jregisterMethod (jheaderOf anonymous_) "handleEvent" (\() -> anonymousGDSwtWindow1_handleEvent this anonymous_)
    pure anonymous_

anonymousGDSwtWindow1_handleEvent (this :: GDSwtWindow) (anonymous_ :: Listener.Listener) (event :: EclipseEvent.EclipseEvent) = ( do
            javaCatchReturn $ do
                when (Prelude.not ((javaInstanceOf (jget (event).widget) "Shell"))) $ do
                    javaReturn (())
                shell <- jpure ((javaCast (jget (event).widget) :: Shell.Shell))
                when (((jio (Shell.getParent shell)) /= javaNull) || (jio (GDProjectEditor.mayClose ((jio (GDProjectEditor.getInstance)))))) $ do
                    javaReturn (())
                jset (event).doit (False)
                jset (event).type_ (SWT.none)
                (Shell.getMinimized shell) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (Shell.setMinimized shell False)
                Control.Monad.void (Shell.setActive shell)
            pure ()
 ) :: IO (())

-- Java anonymous class new Runnable() {...}
anonymousGDSwtWindow2_ (this :: GDSwtWindow) (display :: EclipseDisplay.EclipseDisplay) (anonymous_ :: Runnable.Runnable) = do
    jregisterMethod (jheaderOf anonymous_) "run" (\() -> anonymousGDSwtWindow2_run this display anonymous_)
    pure anonymous_

anonymousGDSwtWindow2_run (this :: GDSwtWindow) (display :: EclipseDisplay.EclipseDisplay) (anonymous_ :: Runnable.Runnable) = ( do
                Control.Monad.void (GDSwtWindow.closeShells display)
                pure ()
 ) :: IO (())

