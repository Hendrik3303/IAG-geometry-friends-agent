(clear-all)

(define-model model-iag

  ;; Parameters
  (sgp :esc t)
  (sgp :overstuff-aural-location nil)

  (chunk-type (polygon-feature (:include visual-location)) regular)
  (chunk-type (polygon (:include visual-object)) sides)
  (define-chunks true false polygon)

  ;; goal
  (chunk-type goal state)

  ;; Declarative Memory
  (add-dm
    (start)
    (first-goal isa goal state start))

  (goal-focus first-goal)

)