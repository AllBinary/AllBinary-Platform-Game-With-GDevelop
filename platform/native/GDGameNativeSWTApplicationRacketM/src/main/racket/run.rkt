#lang racket/base

(require racket/runtime-path compiler/cm)
(define-runtime-path entry "src/org/microemu/app/NativeBareMain.rkt")
(when (file-stream-port? (current-output-port))
  (file-stream-buffer-mode (current-output-port) 'line))
;; Save bytecode for lazily loaded modules beside the staged sources.
(parameterize ([current-load/use-compiled (make-compilation-manager-load/use-compiled-handler)])
  ((dynamic-require entry 'NativeBareMain.jm_main_1) (vector)))
