(clear-all)

(define-model model-iag

  ;; Parameters
  (sgp :esc t)
  (sgp :overstuff-aural-location nil)

  (chunk-type (polygon-feature (:include visual-location)) regular)
  (chunk-type (polygon (:include visual-object)) sides)
  (define-chunks true false polygon)

  ;; goal, Object saves which object we are controlling
  (chunk-type goal state object)

  ;; Declarative Memory
  (add-dm
    (listen-for-server) (focus-on-server-message) (process-server-message)
    (server)
    (first-goal isa goal state listen-for-server))
    

  (goal-focus first-goal)


  ;; First listen to server whether the agent is a disc or a rect
  ;; Requesting audio-location not strictly necessary, if buffer stuffing is enabled (default)
  ;; This is just copied from the bfs agent we had given and slightly changed to fit in our architecture
  (p listen-to-server
    =goal>
      state listen-for-server
    ==>
    +aural-location>
      isa      audio-event
      location SERVER
    =goal>
    state focus-on-server-message
  )

  (p focus-on-server-message
    =goal>
      state focus-on-server-message
    =aural-location>
      isa      audio-event
      location SERVER
    ?aural>
        state    free
    ==>
    +aural>
      isa      sound
      event    =aural-location
    =goal>
        state process-server-message
  )

  (p process-server-message
    =goal>
      state process-server-message
    =aural>
      isa      sound
      content  =message
    ==>
    =goal>
      object =message
      state TODO
    !output! ("I'm playin as  ~a~%" =message) ;;Printing to the ACT-R console
  )

)