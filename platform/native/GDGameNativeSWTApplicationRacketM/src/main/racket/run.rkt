#lang racket/base

(require racket/runtime-path)
(define-runtime-path entry "src/org/microemu/app/NativeBareMain.rkt")
(when (file-stream-port? (current-output-port))
  (file-stream-buffer-mode (current-output-port) 'line))
;; Lazy imports repeatedly resolve the same relative paths. Cache only the
;; resolved name, and defer to Racket whenever a module still needs loading.
;; A caller can be holding a Java monitor, so never acquire a registry lock.
(define resolve (current-module-name-resolver))
(define known (make-hash))
(define targets (make-hash))
(define (ready table key load?)
  (define hit (hash-ref table key #f))
  (and hit (or (not load?) (module-declared? hit #f)) hit))
(define resolve-game-module
  (case-lambda
    [(name ns) (resolve name ns)]
    [(name parent stx load?)
     (define origin (and (string? name) (resolved-module-path? parent)
                         (resolved-module-path-name parent)))
     (cond
       [(and (path? origin) (relative-path? name))
        (define key (cons origin name))
        (or (ready known key load?)
            (let-values ([(folder file directory?) (split-path origin)])
              (define destination (simplify-path (build-path folder name) #f))
              (define answer (or (ready targets destination load?) (resolve name parent stx load?)))
              (hash-set! targets destination answer)
              (hash-set! known key answer)
              answer))]
       [else (resolve name parent stx load?)])]))

;; The desktop launcher supplies -y for dependency checks and bytecode caching.
(parameterize ([current-module-name-resolver resolve-game-module])
  ((dynamic-require entry 'NativeBareMain.jm_main_1) (vector)))
