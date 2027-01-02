{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDNativePreview (module GDNativePreview, module GDPreview) where

import GDPreview hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, installConfigured, installConfigured_super, installConfigured_impl, library, library_super, library_impl, load, load_super, load_impl, show_j0, show_j0_super, show_j0_impl, show, show_j2, show_j2_super, show_j2_impl, show, isHeld, isHeld_super, isHeld_impl, start, start_super, start_impl, run, run_super, run_impl, write, write_super, write_impl, connect, connect_super, connect_impl, isAnswering, isAnswering_super, isAnswering_impl, request, request_super, request_impl, open, open_super, open_impl, lOAD, eDITED, sTOP, pROTOCOL, eNCODING, sTATUS, sHOW, oPEN, hELD_MILLIS, tRIES, tRY_MILLIS, cONNECT_MILLIS, rEAD_MILLIS, logUtil, lockObject, home, address, project, edited, shownEdited, isShown, lastShow, isRunning, process, lastProject)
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
import qualified Any -- same package or java.lang
import qualified Process -- same package or java.lang
import qualified Thread -- same package or java.lang
import qualified ProcessBuilder -- same package or java.lang
import qualified GDNativePreviewOutput -- same package or java.lang
import qualified StringBuilder -- same package or java.lang
import qualified GDPreview -- same package or java.lang
import qualified File -- java.io.File
import qualified FileOutputStream -- java.io.FileOutputStream
import qualified IOException -- java.io.IOException
import qualified InputStream -- java.io.InputStream
import qualified HttpURLConnection -- java.net.HttpURLConnection
import qualified URL -- java.net.URL
import qualified URLEncoder -- java.net.URLEncoder
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified GDPreview
import qualified Runnable

default (Int, Int64, Double)

-- implements Runnable
data GDNativePreview = GDNativePreview
    { header_ :: JavaHeader
    , base :: GDPreview.GDPreview
    , logUtil :: IORef (LogUtil.LogUtil)
    , lockObject :: IORef (Any.Any)
    , home :: IORef (File.File)
    , address :: IORef (String)
    , project :: IORef (String)
    , edited :: IORef (String)
    , shownEdited :: IORef (String)
    , isShown :: IORef (Bool)
    , lastShow :: IORef (Int64)
    , isRunning :: IORef (Bool)
    , process :: IORef (Process.Process)
    , lastProject :: IORef (String)
    }

instance JavaNull GDNativePreview where
    javaNull = javaNullRecord "GDNativePreview"

instance JavaEquals GDNativePreview where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDNativePreview where
    (==) = jrecordEquals

instance JavaObjectClass GDNativePreview where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDNativePreview"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDPreview.GDPreview) a => JavaFieldOf.JFieldOf n GDNativePreview a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDNativePreview a where
    jfieldOf object = object.logUtil

instance (a ~ (Any.Any)) => JavaFieldOf.JFieldOf "lockObject" GDNativePreview a where
    jfieldOf object = object.lockObject

instance (a ~ (File.File)) => JavaFieldOf.JFieldOf "home" GDNativePreview a where
    jfieldOf object = object.home

instance (a ~ (String)) => JavaFieldOf.JFieldOf "address" GDNativePreview a where
    jfieldOf object = object.address

instance (a ~ (String)) => JavaFieldOf.JFieldOf "project" GDNativePreview a where
    jfieldOf object = object.project

instance (a ~ (String)) => JavaFieldOf.JFieldOf "edited" GDNativePreview a where
    jfieldOf object = object.edited

instance (a ~ (String)) => JavaFieldOf.JFieldOf "shownEdited" GDNativePreview a where
    jfieldOf object = object.shownEdited

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "isShown" GDNativePreview a where
    jfieldOf object = object.isShown

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "lastShow" GDNativePreview a where
    jfieldOf object = object.lastShow

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "isRunning" GDNativePreview a where
    jfieldOf object = object.isRunning

instance (a ~ (Process.Process)) => JavaFieldOf.JFieldOf "process" GDNativePreview a where
    jfieldOf object = object.process

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lastProject" GDNativePreview a where
    jfieldOf object = object.lastProject

lOAD :: String
lOAD = "load?project="

eDITED :: String
eDITED = "&game="

sTOP :: String
sTOP = "stop"

pROTOCOL :: String
pROTOCOL = "\"protocol\":3"

eNCODING :: String
eNCODING = "UTF-8"

sTATUS :: String
sTATUS = "status"

sHOW :: String
sHOW = "show"

oPEN :: String
oPEN = "open"

hELD_MILLIS :: Int
hELD_MILLIS = 500

tRIES :: Int
tRIES = 100

tRY_MILLIS :: Int
tRY_MILLIS = 200

cONNECT_MILLIS :: Int
cONNECT_MILLIS = 1000

rEAD_MILLIS :: Int
rEAD_MILLIS = 5000

newRecord_ :: IO GDNativePreview
newRecord_ = do
    base <- GDPreview.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    lockObject <- newIORef javaNull
    home <- newIORef javaNull
    address <- newIORef ""
    project <- newIORef ""
    edited <- newIORef ""
    shownEdited <- newIORef ""
    isShown <- newIORef False
    lastShow <- newIORef 0
    isRunning <- newIORef False
    process <- newIORef javaNull
    lastProject <- newIORef ""
    let this = GDNativePreview header_ base logUtil lockObject home address project edited shownEdited isShown lastShow isRunning process lastProject
    jregisterLevel header_ this
    Runnable.registerInterface_ header_
    jregisterMethod header_ "load" (\() -> load_impl this)
    jregisterMethod header_ "show" (\() -> show_j0_impl this)
    jregisterMethod header_ "show_2" (\() -> show_j2_impl this)
    jregisterMethod header_ "isHeld" (\() -> isHeld_impl this)
    jregisterMethod header_ "start" (\() -> start_impl this)
    jregisterMethod header_ "run" (\() -> run_impl this)
    jregisterMethod header_ "write" (\() -> write_impl this)
    jregisterMethod header_ "connect" (\() -> connect_impl this)
    jregisterMethod header_ "isAnswering" (\() -> isAnswering_impl this)
    jregisterMethod header_ "request" (\() -> request_impl this)
    jregisterMethod header_ "open" (\() -> open_impl this)
    pure this

initFields_ :: GDNativePreview -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.lockObject =<< (Any.new_)
    jset this.lastProject ("")
    pure ()


installConfigured :: IO (())
installConfigured = do
    javaCatchReturn $ do
        home <- (System.getProperty "allbinary.gd.preview" "")
        when (((Prelude.length home) == 0) || (Prelude.not (jio (File.isFile ((jio (GDNativePreview.library (jio (File.new_1 home))))))))) $ do
            javaReturn (())
        hoisted_N66997 <- (File.new_1 home)
        hoisted_N66982 <- (new_2 (hoisted_N66997) (jio (jgetProperty ("allbinary.gd.preview.port") >>= \propertyValue_ -> pure (if Prelude.null propertyValue_ then (8097) else (Prelude.read propertyValue_ :: Int)))))
        Control.Monad.void (GDPreview.install (javaCast hoisted_N66982))
        Control.Monad.void (GDPreview.load ((jio (GDPreview.getInstance))) "")
    pure ()

new_2 :: File.File -> Int -> IO GDNativePreview
new_2 home port = do
    this <- newRecord_
    init_2 this home port
    pure this

init_2 :: GDNativePreview -> File.File -> Int -> IO ()
init_2 this home port = do
        GDPreview.init_ this.base
        initFields_ this
        assignedValue <- (File.getAbsoluteFile home)
        jset (this).home (assignedValue)
        jset (this).address ((jconcatStrings [("http://127.0.0.1:"), (javaToString port), ("/")]))
        pure ()


library :: File.File -> IO (File.File)
library home = do
        hoisted_N67334 <- (File.new_2 home "lib")
        (File.new_2 (hoisted_N67334) "preview.jar")


load :: (JavaObjectClass this_) => this_ -> String -> IO (())
load object_ a1 = jmethod object_ "load" (\() -> (load_impl (javaCast object_ :: GDNativePreview))) () a1

load_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
load_super object_ a1 = (load_impl (javaCast object_ :: GDNativePreview)) a1

load_impl :: GDNativePreview -> String -> IO (())
load_impl this !path = do
        do -- synchronized
            jset (this).project (jforceString (path))
            jset (this).edited (javaNull)
            jset (this).shownEdited (javaNull)
            Control.Monad.void (GDNativePreview.start this)
        pure ()


show_j0 :: (JavaObjectClass this_) => this_ -> IO (())
show_j0 object_ = jmethod object_ "show" (\() -> (show_j0_impl (javaCast object_ :: GDNativePreview))) ()

show_j0_super :: (JavaObjectClass this_) => this_ -> IO (())
show_j0_super object_ = (show_j0_impl (javaCast object_ :: GDNativePreview))

show_j0_impl :: GDNativePreview -> IO (())
show_j0_impl this = do
    javaCatchReturn $ do
        do -- synchronized
            (GDNativePreview.isHeld this) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (())
            jset (this).isShown (True)
            Control.Monad.void (GDNativePreview.start this)
    pure ()


show_j2 :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
show_j2 object_ a1 a2 = jmethod object_ "show_2" (\() -> (show_j2_impl (javaCast object_ :: GDNativePreview))) () a1 a2

show_j2_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
show_j2_super object_ a1 a2 = (show_j2_impl (javaCast object_ :: GDNativePreview)) a1 a2

show_j2_impl :: GDNativePreview -> String -> String -> IO (())
show_j2_impl this !path !text = do
    javaCatchReturn $ do
        do -- synchronized
            (GDNativePreview.isHeld this) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (())
            isSame <- jpure ((if (text == javaNull) then ((jget (this).shownEdited) == javaNull) else (text == (jget (this).shownEdited))))
            when (Prelude.not isSame) $ do
                jset (this).project (jforceString (path))
                jset (this).edited (jforceString (text))
                jset (this).shownEdited (jforceString (text))
            jset (this).isShown (True)
            Control.Monad.void (GDNativePreview.start this)
    pure ()

-- The Java overloads of show by their parameter count
class JArity_GDNativePreview_show f_ where
    show :: f_
instance (JavaObjectClass this_, r_ ~ (())) => JArity_GDNativePreview_show (this_ -> IO r_) where
    show = show_j0
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (String), r_ ~ (())) => JArity_GDNativePreview_show (this_ -> a1 -> a2 -> IO r_) where
    show = show_j2


isHeld :: (JavaObjectClass this_) => this_ -> IO (Bool)
isHeld object_ = jmethod object_ "isHeld" (\() -> (isHeld_impl (javaCast object_ :: GDNativePreview))) ()

isHeld_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isHeld_super object_ = (isHeld_impl (javaCast object_ :: GDNativePreview))

isHeld_impl :: GDNativePreview -> IO (Bool)
isHeld_impl this = do
        time <- jcurrentTimeMillis
        isHeld <- jpure (((time - (jget (this).lastShow)) < ((Prelude.fromIntegral GDNativePreview.hELD_MILLIS))))
        jset (this).lastShow (time)
        jpure (isHeld)


start :: (JavaObjectClass this_) => this_ -> IO (())
start object_ = jmethod object_ "start" (\() -> (start_impl (javaCast object_ :: GDNativePreview))) ()

start_super :: (JavaObjectClass this_) => this_ -> IO (())
start_super object_ = (start_impl (javaCast object_ :: GDNativePreview))

start_impl :: GDNativePreview -> IO (())
start_impl this = do
        readIORef (this).isRunning >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset (this).isRunning (True)
            thread <- (Thread.new_2 this "GDPreview")
            Control.Monad.void (Thread.setDaemon thread True)
            Control.Monad.void (Thread.start thread)
        pure ()


run :: (JavaObjectClass this_) => this_ -> IO (())
run object_ = jmethod object_ "run" (\() -> (run_impl (javaCast object_ :: GDNativePreview))) ()

run_super :: (JavaObjectClass this_) => this_ -> IO (())
run_super object_ = (run_impl (javaCast object_ :: GDNativePreview))

run_impl :: GDNativePreview -> IO (())
run_impl this = do
    javaCatchReturn $ do
        (>> javaThrow (JavaException "IllegalStateException" "the end of an infinite loop")) $ fix $ \loop -> pure () >>= \() -> when True $ javaIteration (loop) $ do
            nextProject <- newIORef =<< jpure ("")
            nextEdited <- newIORef =<< jpure ("")
            isNextShown <- newIORef =<< jpure (False :: Bool)
            do -- synchronized
                jset nextProject (jforceString ((jget (this).project)))
                jset nextEdited (jforceString ((jget (this).edited)))
                jset isNextShown ((jget (this).isShown))
                jset (this).project (javaNull)
                jset (this).edited (javaNull)
                jset (this).isShown (False)
                when (((jget nextProject) == javaNull) && (Prelude.not (jget isNextShown))) $ do
                    jset (this).isRunning (False)
                    javaReturn (())
            Control.Exception.handle (\(e :: JavaException) -> do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "The preview server did not answer" this "run" e)
                ) $ do
                isNew <- (GDNativePreview.connect this)
                path <- jpure ((if (((jget nextProject) == javaNull) && isNew) then (jget (this).lastProject) else (jget nextProject)))
                when ((path /= javaNull) && ((Prelude.length path) > 0)) $ do
                    jset (this).lastProject (jforceString (path))
                    file <- (File.new_1 path)
                    hoisted_N69399 <- (File.getParent ((jio (File.getAbsoluteFile file))))
                    hoisted_N69380 <- (URLEncoder.encode (hoisted_N69399) (GDNativePreview.eNCODING))
                    command <- newIORef =<< jpure ((jconcatStrings [(GDNativePreview.lOAD), (javaToString hoisted_N69380)]))
                    readIORef nextEdited >>= \javaGuardValue_ -> when (javaGuardValue_ /= javaNull) $ do
                        hoisted_N69572 <- (File.getPath ((jio (GDNativePreview.write this (jget nextEdited)))))
                        hoisted_N69553 <- (URLEncoder.encode (hoisted_N69572) (GDNativePreview.eNCODING))
                        jset command ((jconcatStrings [((jget command)), (GDNativePreview.eDITED), (javaToString hoisted_N69553)]))
                    Control.Monad.void (GDNativePreview.request this (jget command))
                readIORef isNextShown >>= \javaGuardValue_ -> when (javaGuardValue_ && (Prelude.not ((jio (GDNativePreview.request this (GDNativePreview.sHOW))) == (GDNativePreview.oPEN)))) $ do
                    Control.Monad.void (GDNativePreview.open this)
        javaThrow (JavaException "IllegalStateException" "the end of a method with a value")
    pure ()


-- throws IOException
write :: (JavaObjectClass this_) => this_ -> String -> IO (File.File)
write object_ a1 = jmethod object_ "write" (\() -> (write_impl (javaCast object_ :: GDNativePreview))) () a1

write_super :: (JavaObjectClass this_) => this_ -> String -> IO (File.File)
write_super object_ a1 = (write_impl (javaCast object_ :: GDNativePreview)) a1

write_impl :: GDNativePreview -> String -> IO (File.File)
write_impl this !text = do
        hoisted_N69952 <- (File.new_2 (jget (this).home) "work")
        folder <- (File.new_2 (hoisted_N69952) "edited")
        Control.Monad.void (File.mkdirs folder)
        file <- (File.new_2 folder "game.json")
        output <- (FileOutputStream.new_1 file)
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            Control.Monad.void (FileOutputStream.close output)
            ) $ do
            Control.Monad.void (FileOutputStream.write output (jgetBytes text))
        jpure (file)


-- throws Exception
connect :: (JavaObjectClass this_) => this_ -> IO (Bool)
connect object_ = jmethod object_ "connect" (\() -> (connect_impl (javaCast object_ :: GDNativePreview))) ()

connect_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
connect_super object_ = (connect_impl (javaCast object_ :: GDNativePreview))

connect_impl :: GDNativePreview -> IO (Bool)
connect_impl this = do
    javaCatchReturn $ do
        (GDNativePreview.isAnswering this) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            when ((jstringIndexOf (jio (GDNativePreview.request this (GDNativePreview.sTATUS))) (GDNativePreview.pROTOCOL) 0) >= 0) $ do
                javaReturn (False :: Bool)
            Control.Monad.void (GDNativePreview.request this (GDNativePreview.sTOP))
            index <- newIORef =<< jpure (0 :: Int)
            fix $ \loop -> pure () >>= \() -> when (((jget index) < GDNativePreview.tRIES) && (jio (GDNativePreview.isAnswering this))) $ javaIteration (do { jset index (jint ((jget index) + 1)); loop }) $ do
                Control.Monad.void (threadDelay (Prelude.fromIntegral (Prelude.fromIntegral GDNativePreview.tRY_MILLIS) * 1000))
        hoisted_N70757 <- (jgetProperty "java.home")
        hoisted_N70742 <- (File.new_2 (hoisted_N70757) "bin")
        hoisted_N70718 <- (File.getPath ((jio (File.new_2 (hoisted_N70742) "java"))))
        java <- (System.getProperty "allbinary.gd.preview.java" (hoisted_N70718))
        hoisted_N70930 <- jpure ((jget (this).home))
        hoisted_N70906 <- (File.getPath ((jio (File.new_2 hoisted_N70930 "work"))))
        hoisted_N70990 <- jpure ((jget (this).home))
        hoisted_N70962 <- (File.getPath ((jio (GDNativePreview.library hoisted_N70990))))
        hoisted_N71038 <- jpure ((jget (this).address))
        hoisted_N71015 <- (URL.getPort ((jio (URL.new_1 hoisted_N71038))))
        hoisted_N71064 <- (File.getPath ((jget (this).home)))
        builder <- (ProcessBuilder.new_1 (jarrayFromList [java, "-Xmx2500m", "-Dallbinary.preview.parent=true", (jconcatStrings [("-Djava.io.tmpdir="), (javaToString hoisted_N70906)]), "-jar", hoisted_N70962, (jconcatStrings [(javaToString hoisted_N71015), ("")]), hoisted_N71064]))
        hoisted_N71157 <- (File.new_2 (jget (this).home) "templates")
        hoisted_N71142 <- (File.new_2 (hoisted_N71157) "GDToolJavaLibraryM")
        Control.Monad.void (ProcessBuilder.directory builder (hoisted_N71142))
        Control.Monad.void (ProcessBuilder.redirectErrorStream builder True)
        assignedValue <- (ProcessBuilder.start builder)
        jset (this).process (assignedValue)
        hoisted_N71338 <- (Process.getInputStream ((jget (this).process)))
        hoisted_N71324 <- (GDNativePreviewOutput.new_1 (hoisted_N71338))
        output <- (Thread.new_2 (hoisted_N71324) "GDPreviewOutput")
        Control.Monad.void (Thread.setDaemon output True)
        Control.Monad.void (Thread.start output)
        forM_ [0 .. GDNativePreview.tRIES - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (threadDelay (Prelude.fromIntegral (Prelude.fromIntegral GDNativePreview.tRY_MILLIS) * 1000))
            (GDNativePreview.isAnswering this) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (True :: Bool)
        Control.Monad.void (Process.destroy ((jget (this).process)))
        javaThrow ((JavaException "IOException" (jget (this).address)))


isAnswering :: (JavaObjectClass this_) => this_ -> IO (Bool)
isAnswering object_ = jmethod object_ "isAnswering" (\() -> (isAnswering_impl (javaCast object_ :: GDNativePreview))) ()

isAnswering_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isAnswering_super object_ = (isAnswering_impl (javaCast object_ :: GDNativePreview))

isAnswering_impl :: GDNativePreview -> IO (Bool)
isAnswering_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(javaCaught_ :: JavaException) -> if jexceptionIs javaCaught_ "IOException" then (let notStarted = javaCaught_ in do
            javaReturn (False :: Bool)
            ) else throwIO javaCaught_) $ do
            Control.Monad.void (GDNativePreview.request this (GDNativePreview.sTATUS))
            javaReturn (True :: Bool)


-- throws IOException
request :: (JavaObjectClass this_) => this_ -> String -> IO (String)
request object_ a1 = jmethod object_ "request" (\() -> (request_impl (javaCast object_ :: GDNativePreview))) () a1

request_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
request_super object_ a1 = (request_impl (javaCast object_ :: GDNativePreview)) a1

request_impl :: GDNativePreview -> String -> IO (String)
request_impl this !command = do
    javaCatchReturn $ do
        hoisted_N71872 <- (URL.openConnection ((jio (URL.new_1 (jconcatStrings [((jget (this).address)), ("preview/"), (command)])))))
        connection <- jpure ((javaCast hoisted_N71872 :: HttpURLConnection.HttpURLConnection))
        Control.Monad.void (HttpURLConnection.setConnectTimeout connection (GDNativePreview.cONNECT_MILLIS))
        Control.Monad.void (HttpURLConnection.setReadTimeout connection (GDNativePreview.rEAD_MILLIS))
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            Control.Monad.void (HttpURLConnection.disconnect connection)
            ) $ do
            (HttpURLConnection.getResponseCode connection) >>= \javaGuardValue_ -> when (javaGuardValue_ /= HttpURLConnection.hTTP_OK) $ do
                hoisted_N72188 <- (HttpURLConnection.getResponseCode connection)
                javaThrow ((JavaException "IOException" (jconcatStrings [(command), (" "), (javaToString hoisted_N72188)])))
            answer <- (StringBuilder.new_)
            input <- (fmap (\value_ -> javaCast value_ :: InputStream.InputStream) (HttpURLConnection.getInputStream connection))
            (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
                Control.Monad.void (InputStream.close input)
                ) $ do
                next <- newIORef =<< (InputStream.read input)
                fix $ \loop -> pure () >>= \() -> readIORef next >>= \javaGuardValue_ -> when (javaGuardValue_ /= (Prelude.negate 1)) $ javaIteration (loop) $ do
                    Control.Monad.void (StringBuilder.append answer (Prelude.toEnum (Prelude.fromIntegral (jget next)) :: Char))
                    assignedValue <- (InputStream.read input)
                    jset next (assignedValue)
            javaReturn =<< (StringBuilder.toString answer)


-- throws IOException
open :: (JavaObjectClass this_) => this_ -> IO (())
open object_ = jmethod object_ "open" (\() -> (open_impl (javaCast object_ :: GDNativePreview))) ()

open_super :: (JavaObjectClass this_) => this_ -> IO (())
open_super object_ = (open_impl (javaCast object_ :: GDNativePreview))

open_impl :: GDNativePreview -> IO (())
open_impl this = do
    javaCatchReturn $ do
        when ("true" == (jio (jgetProperty "allbinary.test.blockExternalLaunch"))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jconcatStrings [("Blocked "), ((jget (this).address))]) this "open")
            javaReturn (())
        system <- jpure ((Prelude.map Data.Char.toLower (jio (System.getProperty "os.name" ""))))
        command <- newIORef =<< jpure (javaNull)
        if (Data.List.isPrefixOf "windows" system) then do
            jset command ((jarrayFromList ["rundll32", "url.dll,FileProtocolHandler", (jget (this).address)]))
        else if (Data.List.isPrefixOf "mac" system) then do
            jset command ((jarrayFromList ["open", (jget (this).address)]))
        else do
            jset command ((jarrayFromList ["xdg-open", (jget (this).address)]))
        Control.Monad.void (ProcessBuilder.start ((jio (ProcessBuilder.new_1 (jget command)))))
    pure ()

-- Java nested class GDNativePreviewOutput: move it to its own module GDNativePreviewOutput

