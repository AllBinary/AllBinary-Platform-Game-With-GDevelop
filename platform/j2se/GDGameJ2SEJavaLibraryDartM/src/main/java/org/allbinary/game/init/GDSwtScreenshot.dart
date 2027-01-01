// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.init

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/nio/file/Files.dart';
import 'package:allbinary/java/nio/file/Path.dart';
import 'package:allbinary/java/nio/file/Paths.dart';
import 'package:allbinary/org/allbinary/game/layout/GDScreenshot.dart';
import 'package:allbinary/org/eclipse/swt/SWT.dart';
import 'package:allbinary/org/eclipse/swt/graphics/ImageData.dart';
import 'package:allbinary/org/eclipse/swt/graphics/ImageLoader.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Display.dart';
import 'package:allbinary/org/microemu/device/DeviceFactory.dart';
import 'package:allbinary/org/microemu/device/swt/SwtDeviceDisplay.dart';
import 'package:allbinary/org/microemu/device/swt/SwtMutableImage.dart';

class GDSwtScreenshot extends GDScreenshot {
    

    @override
    void save(dynamic filename) {
        final Path target = Paths.get(filename).toAbsolutePath().normalize();
        final Display display = Display.getDefault();
        final ImageLoader loader = ImageLoader();
        display.syncExec(JGDSwtScreenshotAnon1((JGDSwtScreenshotAnon1 jthis) {
                final SwtDeviceDisplay device = jJavaCast<SwtDeviceDisplay>(DeviceFactory.getDevice().getDeviceDisplay());
                final dynamic frame = device.getDisplayImage();
                if (frame == null || frame.image.isDisposed()) {
                    throw JException('IllegalStateException', "No game frame available");
                }
                loader.data = <ImageData?>[frame.image.getImageData()];
            }));
        Files.createDirectories(target.getParent());
        loader.save(jToString(target), SWT.IMAGE_PNG);
    }
}

// The Java anonymous class of Runnable: its methods call the closures of the creation site
class JGDSwtScreenshotAnon1 implements Runnable {
    final Function jf_run_1;

    JGDSwtScreenshotAnon1(this.jf_run_1);

    @override
    void run() {
        this.jf_run_1(this);
    }
}

