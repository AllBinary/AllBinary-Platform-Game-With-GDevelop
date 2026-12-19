{-# LANGUAGE ForeignFunctionInterface #-}
module Main (main) where
import Control.Concurrent (runInBoundThread)
import Control.Monad (void)
import Data.Word (Word32)
import System.IO (BufferMode(LineBuffering), hSetBuffering, stdout)
import AllBinaryJava (jnewArray)
import qualified EclipseDisplay
import qualified OS
import qualified BareMain
import qualified JavaClassRegistry
import qualified GDGameDesktopMIDlet
import qualified SwtDevice
import qualified WinBMPFileFormat
import qualified WinICOFileFormat
import qualified GIFFileFormat
import qualified ImageData
import qualified PngChunk
import qualified PNGFileFormat
import qualified FastPNGFileFormat
import qualified JPEGFileFormat
import qualified TIFFFileFormat
import qualified OS2BMPFileFormat

-- Windows timer resolution 1 ms (like the JVM high resolution sleeps): GHC threadDelay (Thread.sleep) and the SWT
-- message waits otherwise wake on 15.6 ms ticks, which caps the game frame rate
foreign import ccall unsafe "timeBeginPeriod" c_timeBeginPeriod :: Word32 -> IO Word32

main :: IO ()
main = runInBoundThread $ do
    hSetBuffering stdout LineBuffering
    void (c_timeBeginPeriod 1)
    JavaClassRegistry.register "GDGameDesktopMIDlet" GDGameDesktopMIDlet.new_
    JavaClassRegistry.register "SwtDevice" SwtDevice.new_
    JavaClassRegistry.register "org.microemu.device.swt.SwtDevice" SwtDevice.new_
    JavaClassRegistry.register "org.eclipse.swt.internal.image.WinBMPFileFormat" WinBMPFileFormat.new_
    JavaClassRegistry.register "org.eclipse.swt.internal.image.WinICOFileFormat" WinICOFileFormat.new_
    JavaClassRegistry.register "org.eclipse.swt.internal.image.GIFFileFormat" GIFFileFormat.new_
    JavaClassRegistry.register "org.eclipse.swt.internal.image.PNGFileFormat" FastPNGFileFormat.new_
    JavaClassRegistry.register "org.eclipse.swt.internal.image.JPEGFileFormat" JPEGFileFormat.new_
    JavaClassRegistry.register "org.eclipse.swt.internal.image.TIFFFileFormat" TIFFFileFormat.new_
    JavaClassRegistry.register "org.eclipse.swt.internal.image.OS2BMPFileFormat" OS2BMPFileFormat.new_
    -- Java runs the OS static initializer on first use: IsWinNT, IsUnicode, WIN32_VERSION (GetVersionEx). Without it
    -- SWT took its Windows 95 paths (ANSI A functions, no AlphaBlend in GC.drawBitmapAlpha). 2026-12-12
    OS.staticInit_
    ImageData.staticInit_
    PngChunk.staticInit_
    EclipseDisplay.staticInit_
    BareMain.main2_j7 (jnewArray 0 "") "GDGameDesktopMIDlet" "/gd_icon.ico" 1280 720 False False
