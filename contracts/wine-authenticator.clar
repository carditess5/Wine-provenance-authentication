;; Wine Authenticator Smart Contract
;; Verify wine authenticity, track storage conditions, record ownership transfers, maintain provenance records, and prevent counterfeiting

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-unauthorized (err u102))
(define-constant err-already-exists (err u103))
(define-constant err-invalid-transfer (err u104))
(define-constant err-not-producer (err u105))
(define-constant err-invalid-storage (err u106))
(define-constant err-bottle-consumed (err u107))

;; Data Variables
(define-data-var bottle-id-nonce uint u0)
(define-data-var storage-record-nonce uint u0)

;; Data Maps
(define-map producers principal bool)

(define-map wine-bottles
    uint
    {
        producer: principal,
        owner: principal,
        vintage: uint,
        varietal: (string-ascii 100),
        vineyard: (string-ascii 100),
        region: (string-ascii 100),
        production-date: uint,
        bottle-size: uint,
        alcohol-content: uint,
        authentication-hash: (buff 32),
        is-authentic: bool,
        is-consumed: bool,
        registered-at: uint
    }
)

(define-map storage-conditions
    uint
    {
        bottle-id: uint,
        temperature: int,
        humidity: uint,
        storage-location: (string-ascii 200),
        facility-name: (string-ascii 100),
        recorded-by: principal,
        recorded-at: uint,
        is-optimal: bool,
        notes: (string-ascii 500)
    }
)

(define-map ownership-history
    {bottle-id: uint, transfer-index: uint}
    {
        from-owner: principal,
        to-owner: principal,
        transfer-price: uint,
        transfer-date: uint,
        authentication-verified: bool,
        transfer-notes: (string-ascii 300)
    }
)

(define-map bottle-transfer-count uint uint)

(define-map provenance-records
    uint
    {
        bottle-id: uint,
        total-transfers: uint,
        last-inspection: uint,
        last-storage-check: uint,
        condition-violations: uint,
        current-valuation: uint
    }
)

;; Authorization Functions
(define-public (add-producer (producer principal))
    (begin
        (asserts! (is-eq tx-sender contract-owner) err-owner-only)
        (ok (map-set producers producer true))
    )
)

(define-public (remove-producer (producer principal))
    (begin
        (asserts! (is-eq tx-sender contract-owner) err-owner-only)
        (ok (map-delete producers producer))
    )
)

(define-read-only (is-producer (producer principal))
    (default-to false (map-get? producers producer))
)

;; Wine Registration Functions
(define-public (register-wine-bottle 
    (vintage uint)
    (varietal (string-ascii 100))
    (vineyard (string-ascii 100))
    (region (string-ascii 100))
    (production-date uint)
    (bottle-size uint)
    (alcohol-content uint)
    (authentication-hash (buff 32))
)
    (let
        (
            (new-bottle-id (+ (var-get bottle-id-nonce) u1))
        )
        (asserts! (is-producer tx-sender) err-not-producer)
        (asserts! (is-none (map-get? wine-bottles new-bottle-id)) err-already-exists)
        
        (map-set wine-bottles new-bottle-id
            {
                producer: tx-sender,
                owner: tx-sender,
                vintage: vintage,
                varietal: varietal,
                vineyard: vineyard,
                region: region,
                production-date: production-date,
                bottle-size: bottle-size,
                alcohol-content: alcohol-content,
                authentication-hash: authentication-hash,
                is-authentic: true,
                is-consumed: false,
                registered-at: block-height
            }
        )
        
        (map-set provenance-records new-bottle-id
            {
                bottle-id: new-bottle-id,
                total-transfers: u0,
                last-inspection: block-height,
                last-storage-check: block-height,
                condition-violations: u0,
                current-valuation: u0
            }
        )
        
        (map-set bottle-transfer-count new-bottle-id u0)
        (var-set bottle-id-nonce new-bottle-id)
        (ok new-bottle-id)
    )
)

;; Storage Condition Recording
(define-public (record-storage-condition
    (bottle-id uint)
    (temperature int)
    (humidity uint)
    (storage-location (string-ascii 200))
    (facility-name (string-ascii 100))
    (is-optimal bool)
    (notes (string-ascii 500))
)
    (let
        (
            (bottle (unwrap! (map-get? wine-bottles bottle-id) err-not-found))
            (new-record-id (+ (var-get storage-record-nonce) u1))
            (provenance (unwrap! (map-get? provenance-records bottle-id) err-not-found))
        )
        (asserts! (is-eq tx-sender (get owner bottle)) err-unauthorized)
        (asserts! (not (get is-consumed bottle)) err-bottle-consumed)
        
        (map-set storage-conditions new-record-id
            {
                bottle-id: bottle-id,
                temperature: temperature,
                humidity: humidity,
                storage-location: storage-location,
                facility-name: facility-name,
                recorded-by: tx-sender,
                recorded-at: block-height,
                is-optimal: is-optimal,
                notes: notes
            }
        )
        
        (map-set provenance-records bottle-id
            (merge provenance {
                last-storage-check: block-height,
                condition-violations: (if is-optimal 
                    (get condition-violations provenance)
                    (+ (get condition-violations provenance) u1)
                )
            })
        )
        
        (var-set storage-record-nonce new-record-id)
        (ok new-record-id)
    )
)

;; Ownership Transfer Functions
(define-public (transfer-ownership
    (bottle-id uint)
    (new-owner principal)
    (transfer-price uint)
    (transfer-notes (string-ascii 300))
)
    (let
        (
            (bottle (unwrap! (map-get? wine-bottles bottle-id) err-not-found))
            (current-transfer-count (default-to u0 (map-get? bottle-transfer-count bottle-id)))
            (new-transfer-count (+ current-transfer-count u1))
            (provenance (unwrap! (map-get? provenance-records bottle-id) err-not-found))
        )
        (asserts! (is-eq tx-sender (get owner bottle)) err-unauthorized)
        (asserts! (not (is-eq tx-sender new-owner)) err-invalid-transfer)
        (asserts! (get is-authentic bottle) err-unauthorized)
        (asserts! (not (get is-consumed bottle)) err-bottle-consumed)
        
        (map-set ownership-history
            {bottle-id: bottle-id, transfer-index: new-transfer-count}
            {
                from-owner: tx-sender,
                to-owner: new-owner,
                transfer-price: transfer-price,
                transfer-date: block-height,
                authentication-verified: true,
                transfer-notes: transfer-notes
            }
        )
        
        (map-set wine-bottles bottle-id
            (merge bottle {owner: new-owner})
        )
        
        (map-set bottle-transfer-count bottle-id new-transfer-count)
        
        (map-set provenance-records bottle-id
            (merge provenance {
                total-transfers: new-transfer-count,
                current-valuation: transfer-price
            })
        )
        
        (ok true)
    )
)

;; Mark Bottle as Consumed
(define-public (mark-consumed (bottle-id uint))
    (let
        (
            (bottle (unwrap! (map-get? wine-bottles bottle-id) err-not-found))
        )
        (asserts! (is-eq tx-sender (get owner bottle)) err-unauthorized)
        (asserts! (not (get is-consumed bottle)) err-bottle-consumed)
        
        (ok (map-set wine-bottles bottle-id
            (merge bottle {is-consumed: true})
        ))
    )
)

;; Authentication Verification
(define-public (verify-authenticity (bottle-id uint) (provided-hash (buff 32)))
    (let
        (
            (bottle (unwrap! (map-get? wine-bottles bottle-id) err-not-found))
        )
        (ok (is-eq (get authentication-hash bottle) provided-hash))
    )
)

;; Read-only Functions
(define-read-only (get-bottle-details (bottle-id uint))
    (ok (unwrap! (map-get? wine-bottles bottle-id) err-not-found))
)

(define-read-only (get-storage-record (record-id uint))
    (ok (unwrap! (map-get? storage-conditions record-id) err-not-found))
)

(define-read-only (get-ownership-record (bottle-id uint) (transfer-index uint))
    (ok (unwrap! (map-get? ownership-history {bottle-id: bottle-id, transfer-index: transfer-index}) err-not-found))
)

(define-read-only (get-provenance (bottle-id uint))
    (ok (unwrap! (map-get? provenance-records bottle-id) err-not-found))
)

(define-read-only (get-bottle-owner (bottle-id uint))
    (let
        (
            (bottle (unwrap! (map-get? wine-bottles bottle-id) err-not-found))
        )
        (ok (get owner bottle))
    )
)

(define-read-only (get-transfer-count (bottle-id uint))
    (ok (default-to u0 (map-get? bottle-transfer-count bottle-id)))
)

(define-read-only (is-bottle-authentic (bottle-id uint))
    (let
        (
            (bottle (unwrap! (map-get? wine-bottles bottle-id) err-not-found))
        )
        (ok (get is-authentic bottle))
    )
)

(define-read-only (is-bottle-consumed (bottle-id uint))
    (let
        (
            (bottle (unwrap! (map-get? wine-bottles bottle-id) err-not-found))
        )
        (ok (get is-consumed bottle))
    )
)

(define-read-only (get-current-nonce)
    (ok (var-get bottle-id-nonce))
)

