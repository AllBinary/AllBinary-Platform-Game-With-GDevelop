{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.init
module GDSwtClipboard (module GDSwtClipboard, module GDClipboard) where

import GDClipboard hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, watchPaste, watchPaste_super, watchPaste_impl, watch, watch_super, watch_impl, isTaken, isTaken_super, isTaken_impl, key, key_super, key_impl, copy, copy_super, copy_impl, paste, paste_super, paste_impl, isWatching)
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
import qualified Any -- same package or java.lang
import qualified Widget -- same package or java.lang
import qualified Item -- same package or java.lang
import qualified NMHDR -- same package or java.lang
import qualified GDTextInputFocus -- org.allbinary.game.canvas.GDTextInputFocus
import qualified GDClipboard -- org.allbinary.game.layout.GDClipboard
import qualified SWT -- org.eclipse.swt.SWT
import qualified Clipboard -- org.eclipse.swt.dnd.Clipboard
import qualified TextTransfer -- org.eclipse.swt.dnd.TextTransfer
import qualified Transfer -- org.eclipse.swt.dnd.Transfer
import qualified EclipseDisplay -- org.eclipse.swt.widgets.EclipseDisplay
import qualified EclipseEvent -- org.eclipse.swt.widgets.EclipseEvent
import qualified Listener -- org.eclipse.swt.widgets.Listener

default (Int, Int64, Double)

data GDSwtClipboard = GDSwtClipboard
    { header_ :: JavaHeader
    , base :: GDClipboard.GDClipboard
    , isWatching :: IORef (Bool)
    }

instance JavaNull GDSwtClipboard where
    javaNull = javaNullRecord "GDSwtClipboard"

instance JavaEquals GDSwtClipboard where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSwtClipboard where
    (==) = jrecordEquals

instance JavaObjectClass GDSwtClipboard where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.init.GDSwtClipboard"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDClipboard.GDClipboard) a => JavaFieldOf.JFieldOf n GDSwtClipboard a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "isWatching" GDSwtClipboard a where
    jfieldOf object = object.isWatching

newRecord_ :: IO GDSwtClipboard
newRecord_ = do
    base <- GDClipboard.newRecord_
    let header_ = base.header_
    isWatching <- newIORef False
    let this = GDSwtClipboard header_ base isWatching
    jregisterLevel header_ this
    jregisterMethod header_ "watchPaste" (\() -> watchPaste_impl this)
    jregisterMethod header_ "watch" (\() -> watch_impl this)
    pure this

initFields_ :: GDSwtClipboard -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDSwtClipboard
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDSwtClipboard -> IO ()
init_ this = do
    GDClipboard.init_ this.base
    initFields_ this


watchPaste :: (JavaObjectClass this_) => this_ -> IO (())
watchPaste object_ = jmethod object_ "watchPaste" (\() -> (watchPaste_impl (javaCast object_ :: GDSwtClipboard))) ()

watchPaste_super :: (JavaObjectClass this_) => this_ -> IO (())
watchPaste_super object_ = (watchPaste_impl (javaCast object_ :: GDSwtClipboard))

watchPaste_impl :: GDSwtClipboard -> IO (())
watchPaste_impl this = do
    javaCatchReturn $ do
        display <- (EclipseDisplay.getDefault)
        (EclipseDisplay.isDisposed display) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        Control.Monad.void (EclipseDisplay.asyncExec display (jio (jnewInterfaceObject Runnable.registerInterface_ Runnable.fromHeader_ >>= anonymousGDSwtClipboard0_ this display)))
    pure ()


watch :: (JavaObjectClass this_) => this_ -> EclipseDisplay.EclipseDisplay -> IO (())
watch object_ a1 = jmethod object_ "watch" (\() -> (watch_impl (javaCast object_ :: GDSwtClipboard))) () a1

watch_super :: (JavaObjectClass this_) => this_ -> EclipseDisplay.EclipseDisplay -> IO (())
watch_super object_ a1 = (watch_impl (javaCast object_ :: GDSwtClipboard)) a1

watch_impl :: GDSwtClipboard -> EclipseDisplay.EclipseDisplay -> IO (())
watch_impl this display = do
    javaCatchReturn $ do
        readIORef (this).isWatching >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (EclipseDisplay.isDisposed display))) $ do
            javaReturn (())
        jset (this).isWatching (True)
        hoisted_N66230 <- jpure (SWT.keyDown)
        Control.Monad.void (EclipseDisplay.addFilter display (hoisted_N66230) (jio (jnewInterfaceObject Listener.registerInterface_ Listener.fromHeader_ >>= anonymousGDSwtClipboard1_ this display)))
    pure ()


isTaken :: EclipseDisplay.EclipseDisplay -> EclipseEvent.EclipseEvent -> IO (Bool)
isTaken display event = do
    javaCatchReturn $ do
        keys <- jpure (((jget (event).stateMask) Data.Bits..&. (jget SWT.mODIFIER_MASK)))
        isControl <- jpure (((keys == (jget SWT.mOD1)) || (keys == (((jget SWT.mOD1) Data.Bits..|. SWT.sHIFT)))))
        when (((keys == (jget SWT.mOD1)) && ((jget (event).keyCode) == (Prelude.fromIntegral (Prelude.fromEnum ('v' :: Char))))) || ((keys == SWT.sHIFT) && ((jget (event).keyCode) == SWT.iNSERT))) $ do
            javaReturn =<< (GDSwtClipboard.paste display)
        when ((keys == (jget SWT.mOD1)) && ((((jget (event).keyCode) == (Prelude.fromIntegral (Prelude.fromEnum ('c' :: Char)))) || ((jget (event).keyCode) == (Prelude.fromIntegral (Prelude.fromEnum ('x' :: Char))))))) $ do
            text <- (GDTextInputFocus.copy ((jio (GDTextInputFocus.getInstance))) ((jget (event).keyCode) == (Prelude.fromIntegral (Prelude.fromEnum ('x' :: Char)))))
            when ((Prelude.length text) > 0) $ do
                Control.Monad.void (GDSwtClipboard.copy display text)
                javaReturn (True :: Bool)
        typed <- jpure ((if ((isControl && ((jget (event).keyCode) > 31)) && ((jget (event).keyCode) < 127)) then (Prelude.toEnum (Prelude.fromIntegral (jget (event).keyCode))) else (jget (event).character)))
        hoisted_N67424 <- (GDTextInputFocus.getInstance)
        hoisted_N67444 <- (GDSwtClipboard.key (jget (event).keyCode))
        (GDTextInputFocus.key hoisted_N67424 (hoisted_N67444) (if ((((Prelude.fromIntegral (Prelude.fromEnum typed))) < 32) || (((Prelude.fromIntegral (Prelude.fromEnum typed))) == 127)) then (Prelude.toEnum (Prelude.fromIntegral (0 :: Int))) else typed) (((keys Data.Bits..&. SWT.sHIFT)) /= 0) isControl)


key :: Int -> IO (Int)
key !code = do
    javaCatchReturn $ do
        when (code == ((Prelude.fromIntegral (Prelude.fromEnum SWT.bS)))) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (GDTextInputFocus.kEY_BACKSPACE) :: Int32) :: Int) :: Int)
        when (code == ((Prelude.fromIntegral (Prelude.fromEnum SWT.dEL)))) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (GDTextInputFocus.kEY_DELETE) :: Int32) :: Int) :: Int)
        when (code == SWT.aRROW_LEFT) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (GDTextInputFocus.kEY_LEFT) :: Int32) :: Int) :: Int)
        when (code == SWT.aRROW_RIGHT) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (GDTextInputFocus.kEY_RIGHT) :: Int32) :: Int) :: Int)
        when (code == SWT.hOME) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (GDTextInputFocus.kEY_HOME) :: Int32) :: Int) :: Int)
        when (code == SWT.eND) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (GDTextInputFocus.kEY_END) :: Int32) :: Int) :: Int)
        when ((code == ((Prelude.fromIntegral (Prelude.fromEnum SWT.cR)))) || (code == SWT.kEYPAD_CR)) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (GDTextInputFocus.kEY_ENTER) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((if (code == ((Prelude.fromIntegral (Prelude.fromEnum SWT.eSC)))) then GDTextInputFocus.kEY_ESCAPE else GDTextInputFocus.kEY_NONE)) :: Int32) :: Int))


copy :: EclipseDisplay.EclipseDisplay -> String -> IO (())
copy display !text = do
        clipboard <- (Clipboard.new_1 display)
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            Control.Monad.void (Clipboard.dispose clipboard)
            ) $ do
            hoisted_N68549 <- (TextTransfer.getInstance)
            Control.Monad.void (Clipboard.setContents_j2 clipboard (jarrayFromList [(jtoObject text)]) (jarrayFromList [(javaCast hoisted_N68549 :: Transfer.Transfer)]))
        pure ()


paste :: EclipseDisplay.EclipseDisplay -> IO (Bool)
paste display = do
    javaCatchReturn $ do
        clipboard <- (Clipboard.new_1 display)
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            Control.Monad.void (Clipboard.dispose clipboard)
            ) $ do
            hoisted_N68799 <- (TextTransfer.getInstance)
            text <- (Clipboard.getContents_j1 clipboard (javaCast hoisted_N68799))
            hoisted_N68846 <- (GDTextInputFocus.getInstance)
            javaReturn =<< (GDTextInputFocus.paste hoisted_N68846 (if (text == javaNull) then "" else (jio (Any.toString text))))


-- Java anonymous class new Runnable() {...}
anonymousGDSwtClipboard0_ (this :: GDSwtClipboard) (display :: EclipseDisplay.EclipseDisplay) (anonymous_ :: Runnable.Runnable) = do
    jregisterMethod (jheaderOf anonymous_) "run" (\() -> anonymousGDSwtClipboard0_run this display anonymous_)
    pure anonymous_

anonymousGDSwtClipboard0_run (this :: GDSwtClipboard) (display :: EclipseDisplay.EclipseDisplay) (anonymous_ :: Runnable.Runnable) = ( do
                Control.Monad.void (GDSwtClipboard.watch this display)
                pure ()
 ) :: IO (())

-- Java anonymous class new Listener() {...}
anonymousGDSwtClipboard1_ (this :: GDSwtClipboard) (display :: EclipseDisplay.EclipseDisplay) (anonymous_ :: Listener.Listener) = do
    jregisterMethod (jheaderOf anonymous_) "handleEvent" (\() -> anonymousGDSwtClipboard1_handleEvent this display anonymous_)
    pure anonymous_

anonymousGDSwtClipboard1_handleEvent (this :: GDSwtClipboard) (display :: EclipseDisplay.EclipseDisplay) (anonymous_ :: Listener.Listener) (event :: EclipseEvent.EclipseEvent) = ( do
                (GDSwtClipboard.isTaken display event) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    jset (event).type_ (SWT.none)
                    jset (event).doit (False)
                pure ()
 ) :: IO (())

