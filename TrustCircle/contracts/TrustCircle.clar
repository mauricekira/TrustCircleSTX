;; TrustCircle STX - Decentralized Peer Lending Network
;; Create lending circles and track IOUs between trusted peers

;; Error codes
(define-constant ERR-PERMISSION-DENIED (err u300))
(define-constant ERR-CIRCLE-UNAVAILABLE (err u301))
(define-constant ERR-ZERO-LOAN (err u302))
(define-constant ERR-NOT-PEER (err u303))

;; Data variables
(define-data-var circle-counter uint u0)

;; Data maps
(define-map lending-circles
  { circle-id: uint }
  {
    label: (string-ascii 50),
    founder: principal,
    operational: bool
  }
)

(define-map circle-peers
  { circle-id: uint, peer: principal }
  { enrolled: bool }
)

(define-map loan-ledger
  { circle-id: uint, peer: principal }
  { net-position: int }
)

;; Establish new lending circle
(define-public (establish-circle (label (string-ascii 50)))
  (let
    (
      (circle-id (+ (var-get circle-counter) u1))
    )
    (map-set lending-circles
      { circle-id: circle-id }
      {
        label: label,
        founder: tx-sender,
        operational: true
      }
    )
    (map-set circle-peers
      { circle-id: circle-id, peer: tx-sender }
      { enrolled: true }
    )
    (map-set loan-ledger
      { circle-id: circle-id, peer: tx-sender }
      { net-position: 0 }
    )
    (var-set circle-counter circle-id)
    (ok circle-id)
  )
)

;; Invite peer to lending circle
(define-public (invite-peer (circle-id uint) (new-peer principal))
  (let
    (
      (circle (unwrap! (map-get? lending-circles { circle-id: circle-id }) ERR-CIRCLE-UNAVAILABLE))
    )
    (asserts! (is-eq tx-sender (get founder circle)) ERR-PERMISSION-DENIED)
    
    (map-set circle-peers
      { circle-id: circle-id, peer: new-peer }
      { enrolled: true }
    )
    (map-set loan-ledger
      { circle-id: circle-id, peer: new-peer }
      { net-position: 0 }
    )
    (ok true)
  )
)

;; Record loan between two peers
(define-public (record-loan (circle-id uint) (loan-value uint) (borrower principal))
  (let
    (
      (lender tx-sender)
      (share (/ loan-value u2))
      (circle (unwrap! (map-get? lending-circles { circle-id: circle-id }) ERR-CIRCLE-UNAVAILABLE))
      (lender-position (default-to 0 (get net-position (map-get? loan-ledger { circle-id: circle-id, peer: lender }))))
      (borrower-position (default-to 0 (get net-position (map-get? loan-ledger { circle-id: circle-id, peer: borrower }))))
    )
    (asserts! (> loan-value u0) ERR-ZERO-LOAN)
    (asserts! (is-some (map-get? circle-peers { circle-id: circle-id, peer: lender })) ERR-NOT-PEER)
    (asserts! (is-some (map-get? circle-peers { circle-id: circle-id, peer: borrower })) ERR-NOT-PEER)
    
    (map-set loan-ledger
      { circle-id: circle-id, peer: lender }
      { net-position: (+ lender-position (- (to-int loan-value) (to-int share))) }
    )
    (map-set loan-ledger
      { circle-id: circle-id, peer: borrower }
      { net-position: (- borrower-position (to-int share)) }
    )
    
    (ok true)
  )
)

;; Read-only functions
(define-read-only (retrieve-circle (circle-id uint))
  (map-get? lending-circles { circle-id: circle-id })
)

(define-read-only (retrieve-position (circle-id uint) (peer principal))
  (default-to 0 
    (get net-position (map-get? loan-ledger { circle-id: circle-id, peer: peer }))
  )
)

(define-read-only (retrieve-circle-counter)
  (var-get circle-counter)
)