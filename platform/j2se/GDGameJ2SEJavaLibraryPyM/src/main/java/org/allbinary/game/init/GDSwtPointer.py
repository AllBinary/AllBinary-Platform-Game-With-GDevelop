# Generated Code Do Not Modify
# package org.allbinary.game.init

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import JavaLambda
from org.allbinary.game.layout.GDPointer import GDPointer


@java_inherited_overloads
class GDSwtPointer(GDPointer):
    def _java_defaults(self):
        vars(self).setdefault("tracking", False)

    def _init_fields(self) -> None:
        if "tracking" not in vars(self): self.tracking: bool = False

    def __init__(self) -> None:
        __class__._java_defaults(self)
        super().__init__()
        __class__._init_fields(self)
    

    def watchButtons(self) -> None:
        from org.eclipse.swt.SWT import SWT
        from org.eclipse.swt.widgets.Display import Display
        display: Display = Display.getDefault()
        if java_predicate(display, "isDisposed"):
            return
        def _java_lambda_N65929(display=display):
            if self.tracking or java_predicate(display, "isDisposed"):
                return
            self.tracking = True
            display.addFilter(SWT.MouseDown, JavaLambda(lambda event: self.recordButton(event.button)))
        display.asyncExec(JavaLambda(_java_lambda_N65929))
    

    def updateCursor(self, show: bool) -> None:
        from org.eclipse.swt.SWT import SWT
        from org.eclipse.swt.graphics.Cursor import Cursor
        from org.eclipse.swt.graphics.ImageData import ImageData
        from org.eclipse.swt.graphics.PaletteData import PaletteData
        from org.eclipse.swt.widgets.Display import Display
        from org.eclipse.swt.widgets.Shell import Shell
        display: Display = Display.getDefault()
        if java_predicate(display, "isDisposed"):
            return
        def _java_lambda_N66247(show=show, display=display):
            for shell in display.getShells():
                if java_predicate(shell, "isDisposed") or shell.getParent() is not None:
                    continue
                key: str = __import__("java.lang.JavaRuntimeStatic", fromlist=["java_class_name"]).java_class_name(GDSwtPointer)
                if show:
                    if isinstance(shell.getData(key), Cursor):
                        shell.setCursor(shell.getData((key if key is not None else "null") + ".original"))
                else:
                    if not (isinstance(shell.getData(key), Cursor)):
                        image: ImageData = ImageData(16, 16, 24, PaletteData(0xff0000, 0xff00, 0xff))
                        image.alphaData = [0] * (256)
                        hidden: Cursor = Cursor(display, image, 0, 0)
                        shell.setData(key, hidden)
                        shell.addListener(SWT.Dispose, JavaLambda(lambda event, hidden=hidden: hidden.dispose()))
                    if shell.getCursor() is not shell.getData(key):
                        shell.setData((key if key is not None else "null") + ".original", shell.getCursor())
                        shell.setCursor(shell.getData(key))
        display.asyncExec(JavaLambda(_java_lambda_N66247))
# from org.eclipse.swt.SWT import SWT
# from org.eclipse.swt.graphics.Cursor import Cursor
# from org.eclipse.swt.graphics.ImageData import ImageData
# from org.eclipse.swt.graphics.PaletteData import PaletteData
# from org.eclipse.swt.widgets.Display import Display
# from org.eclipse.swt.widgets.Shell import Shell


