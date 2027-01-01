// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';

// Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
class GDPreview {
    static GDPreview service = GDPreview();
    

    static void install(GDPreview service) {
        GDPreview.service = service;
    }
    

    static GDPreview getInstance() {
        return GDPreview.service;
    }
    

    void load(dynamic path) {
    }
    

    void show([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (identical(p0, jnone)) {
            this.show$0();
            return;
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && jMatchesJavaReference<String>(p1)) {
            this.show$2(p0, p1);
            return;
        }
        throw JException('NoSuchMethodError', 'show');
    }

    void show$0() {
    }
    

    void show$2(String path, String text) {
    }
}

