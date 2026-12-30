# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


# The host decides whether and how to provide speech recognition. 
class GDVoiceRecognition:

    def _init_fields(self) -> None:
        self.status_field: str = ""
        self.error_field: str = ""
        self.result_field: str = ""
        if "success_field" not in vars(self): self.success_field: bool = False
        if "failed_field" not in vars(self): self.failed_field: bool = False

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def listen(self, language: str) -> None:
        self.reject("Speech recognition unavailable")
    

    def begin(self, message: str) -> None:
        self.success_field = False
        self.failed_field = False
        self.error_field = ""
        self.result_field = ""
        self.status_field = message
    

    def reject(self, message: str) -> None:
        self.begin(message)
        self.error_field = message
        self.failed_field = True
    

    def recognized(self, text: str) -> None:
        self.begin("Recognized")
        self.result_field = text
        self.success_field = True
    

    def success(self) -> bool:
        return self.success_field
    

    def failed(self) -> bool:
        return self.failed_field
    

    def status(self) -> str:
        return self.status_field
    

    def error(self) -> str:
        return self.error_field
    

    def result(self) -> str:
        return self.result_field


