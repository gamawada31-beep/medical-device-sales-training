
(define-constant TRAINER tx-sender)
(define-constant ERR-UNAUTHORIZED u1)
(define-constant ERR-NOT-FOUND u2)
(define-constant ERR-INVALID-SCORE u3)

(define-map product-knowledge
  {trainee-id: uint}
  {trainee-name: (string-ascii 100), device-name: (string-ascii 100), knowledge-score: uint})

(define-map clinical-applications
  {app-id: uint}
  {use-case: (string-ascii 200), clinical-context: (string-ascii 200), effectiveness-rating: uint})

(define-map sales-techniques
  {technique-id: uint}
  {technique-name: (string-ascii 100), strategy: (string-ascii 200), success-rate: uint})

(define-map objection-handling
  {objection-id: uint}
  {objection-type: (string-ascii 100), response-strategy: (string-ascii 200), resolution-rate: uint})

(define-data-var knowledge-counter uint u0)
(define-data-var app-counter uint u0)
(define-data-var technique-counter uint u0)
(define-data-var objection-counter uint u0)

(define-public (record-product-knowledge (trainee-name (string-ascii 100)) (device-name (string-ascii 100)) (knowledge-score uint))
  (if (<= knowledge-score u100)
    (let ((trainee-id (+ (var-get knowledge-counter) u1)))
      (begin
        (map-set product-knowledge
          {trainee-id: trainee-id}
          {trainee-name: trainee-name, device-name: device-name, knowledge-score: knowledge-score})
        (var-set knowledge-counter trainee-id)
        (ok trainee-id)))
    (err ERR-INVALID-SCORE)))

(define-public (add-clinical-application (use-case (string-ascii 200)) (clinical-context (string-ascii 200)) (effectiveness-rating uint))
  (if (is-eq tx-sender TRAINER)
    (if (<= effectiveness-rating u10)
      (let ((app-id (+ (var-get app-counter) u1)))
        (begin
          (map-set clinical-applications
            {app-id: app-id}
            {use-case: use-case, clinical-context: clinical-context, effectiveness-rating: effectiveness-rating})
          (var-set app-counter app-id)
          (ok app-id)))
      (err ERR-INVALID-SCORE))
    (err ERR-UNAUTHORIZED)))

(define-public (document-sales-technique (technique-name (string-ascii 100)) (strategy (string-ascii 200)) (success-rate uint))
  (if (is-eq tx-sender TRAINER)
    (if (<= success-rate u100)
      (let ((technique-id (+ (var-get technique-counter) u1)))
        (begin
          (map-set sales-techniques
            {technique-id: technique-id}
            {technique-name: technique-name, strategy: strategy, success-rate: success-rate})
          (var-set technique-counter technique-id)
          (ok technique-id)))
      (err ERR-INVALID-SCORE))
    (err ERR-UNAUTHORIZED)))

(define-public (record-objection-handling (objection-type (string-ascii 100)) (response-strategy (string-ascii 200)) (resolution-rate uint))
  (if (is-eq tx-sender TRAINER)
    (if (<= resolution-rate u100)
      (let ((objection-id (+ (var-get objection-counter) u1)))
        (begin
          (map-set objection-handling
            {objection-id: objection-id}
            {objection-type: objection-type, response-strategy: response-strategy, resolution-rate: resolution-rate})
          (var-set objection-counter objection-id)
          (ok objection-id)))
      (err ERR-INVALID-SCORE))
    (err ERR-UNAUTHORIZED)))

(define-read-only (get-product-knowledge (trainee-id uint))
  (map-get? product-knowledge {trainee-id: trainee-id}))

(define-read-only (get-clinical-application (app-id uint))
  (map-get? clinical-applications {app-id: app-id}))

(define-read-only (get-sales-technique (technique-id uint))
  (map-get? sales-techniques {technique-id: technique-id}))

(define-read-only (get-objection-handling (objection-id uint))
  (map-get? objection-handling {objection-id: objection-id}))

(define-read-only (get-knowledge-count)
  (var-get knowledge-counter))

(define-read-only (get-app-count)
  (var-get app-counter))

(define-read-only (get-technique-count)
  (var-get technique-counter))

(define-read-only (get-objection-count)
  (var-get objection-counter))

