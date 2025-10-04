;; Mindfulness Notification Spam Orchestrator
;; Sends 127 daily reminders to be present and stop checking your phone
;; Achieves mindfulness through constant digital interruptions - peak irony

;; Constants - the foundation of our mindful chaos
(define-constant CONTRACT_OWNER tx-sender)
(define-constant ERR_NOT_AUTHORIZED (err u401))
(define-constant ERR_USER_NOT_FOUND (err u404))
(define-constant ERR_INVALID_INPUT (err u400))
(define-constant ERR_ALREADY_EXISTS (err u409))
(define-constant ERR_NOTIFICATION_LIMIT_EXCEEDED (err u429))
(define-constant MAX_DAILY_NOTIFICATIONS u127) ;; Peak mindful spam level
(define-constant MIN_NOTIFICATION_INTERVAL u5) ;; Minutes between reminders to be present
(define-constant MINDFULNESS_PARADOX_MULTIPLIER u3) ;; Irony amplification factor
(define-constant PRESENT_MOMENT_VIOLATIONS u50) ;; Threshold for being "too present"
(define-constant DIGITAL_ENLIGHTENMENT_THRESHOLD u200) ;; Points needed for peak irony

;; Data Maps - storing our mindful interruption data
(define-map mindful-users principal {
    username: (string-ascii 50),
    registration-date: uint,
    total-notifications-received: uint,
    daily-mindfulness-score: uint,
    present-moment-violations: uint,
    digital-enlightenment-level: uint,
    notification-addiction-score: uint,
    last-mindfulness-check: uint,
    preferred-interruption-frequency: uint,
    anxiety-about-missing-notifications: uint,
    meta-awareness-level: (string-ascii 30)
})

(define-map notification-schedule principal {
    morning-spam-count: uint,
    afternoon-bombardment: uint,
    evening-mindfulness-assault: uint,
    midnight-awareness-raids: uint,
    total-daily-interruptions: uint,
    custom-spam-messages: (list 10 (string-ascii 200))
})

(define-map mindfulness-metrics principal {
    date: uint,
    notifications-sent: uint,
    mindful-moments-interrupted: uint,
    productivity-destroyed: uint,
    focus-sessions-ruined: uint,
    irony-awareness-achieved: uint,
    present-moment-anxiety: uint
})

(define-map awareness-achievements uint {
    title: (string-ascii 100),
    description: (string-ascii 250),
    interruption-requirement: uint,
    mindfulness-irony-rating: uint
})

(define-map notification-templates uint {
    message: (string-ascii 200),
    irony-level: uint,
    mindfulness-destruction-rating: uint,
    anxiety-induction-factor: uint
})

;; Data Variables - global mindfulness chaos statistics
(define-data-var total-mindful-users uint u0)
(define-data-var global-notifications-sent uint u0)
(define-data-var collective-mindfulness-anxiety uint u0)
(define-data-var irony-awareness-epidemic uint u100)
(define-data-var present-moment-destruction-rate uint u0)
(define-data-var digital-enlightenment-survivors uint u0)

;; Private Functions - the hidden mechanics of mindful chaos

;; Calculate mindfulness irony score based on notification frequency
(define-private (calculate-mindfulness-irony (notifications-received uint) (time-since-last uint))
    (let ((frequency-irony (* notifications-received MINDFULNESS_PARADOX_MULTIPLIER))
          (recency-anxiety (if (> time-since-last u30) (* time-since-last u2) u0))) ;; Anxiety after 30 min
        (+ frequency-irony recency-anxiety)))

;; Determine digital enlightenment level based on notification addiction
(define-private (assess-digital-enlightenment (addiction-score uint))
    (if (<= addiction-score u50)
        "mindfulness-curious"
        (if (<= addiction-score u100)
            "notification-dependent"
            (if (<= addiction-score u150)
                "digitally-enlightened"
                "mindfully-omniscient"))))

;; Calculate present moment anxiety - fear of missing mindfulness reminders
(define-private (calculate-present-moment-anxiety (missed-notifications uint) (daily-goal uint))
    (let ((missing-anxiety (* missed-notifications u10))
          (goal-pressure (* daily-goal u5)))
        (+ missing-anxiety goal-pressure)))

;; Update global mindfulness chaos metrics
(define-private (update-global-mindfulness-chaos (user-notifications uint) (user-anxiety uint))
    (let ((current-chaos (var-get collective-mindfulness-anxiety))
          (new-chaos (+ current-chaos user-anxiety))
          (total-sent (var-get global-notifications-sent))
          (new-total (+ total-sent user-notifications)))
        (var-set collective-mindfulness-anxiety new-chaos)
        (var-set global-notifications-sent new-total)
        (var-set irony-awareness-epidemic (+ (var-get irony-awareness-epidemic) u5))))

;; Generate mindful interruption message based on context
(define-private (generate-mindful-interruption (interruption-count uint))
    (if (<= interruption-count u20)
        "Are you being mindful? Check this notification to find out!"
        (if (<= interruption-count u50)
            "URGENT: Stop what you're doing and be present! (Notification #47 today)"
            "Meta-reminder: You've checked 80+ mindfulness notifications today. Very mindful!"))) 

;; Check if user needs penalty for being too mindful (not enough notifications)
(define-private (apply-under-notification-penalty (user principal) (daily-count uint))
    (let ((user-data (unwrap! (map-get? mindful-users user) ERR_USER_NOT_FOUND))
          (expected-minimum u50)
          (penalty (if (< daily-count expected-minimum) u20 u0))
          (new-anxiety (+ (get anxiety-about-missing-notifications user-data) penalty)))
        (map-set mindful-users user (merge user-data { 
            anxiety-about-missing-notifications: new-anxiety 
        }))
        (ok new-anxiety)))

;; Public Functions - the interface to mindful digital chaos

;; Register for mindfulness notification spam service
(define-public (register-for-mindful-chaos (username (string-ascii 50)) (desired-daily-interruptions uint))
    (let ((caller tx-sender)
          (current-time stacks-block-height))
        (asserts! (is-none (map-get? mindful-users caller)) ERR_ALREADY_EXISTS)
        (asserts! (and (> (len username) u0) (<= desired-daily-interruptions MAX_DAILY_NOTIFICATIONS)) ERR_INVALID_INPUT)
        
        ;; Initialize mindful user with baseline chaos settings
        (map-set mindful-users caller {
            username: username,
            registration-date: current-time,
            total-notifications-received: u0,
            daily-mindfulness-score: u0,
            present-moment-violations: u0,
            digital-enlightenment-level: u0,
            notification-addiction-score: u0,
            last-mindfulness-check: current-time,
            preferred-interruption-frequency: desired-daily-interruptions,
            anxiety-about-missing-notifications: u0,
            meta-awareness-level: "blissfully-unaware"
        })
        
        ;; Set up notification bombardment schedule
        (map-set notification-schedule caller {
            morning-spam-count: (/ desired-daily-interruptions u4),
            afternoon-bombardment: (/ desired-daily-interruptions u3),
            evening-mindfulness-assault: (/ desired-daily-interruptions u4),
            midnight-awareness-raids: (/ desired-daily-interruptions u6),
            total-daily-interruptions: desired-daily-interruptions,
            custom-spam-messages: (list 
                "Be present! (While reading this digital message)"
                "Stop using your phone! (Sent to your phone)"
                "Breathe mindfully! *BUZZ* *BUZZ* *BUZZ*"
                "You've been mindful for 3 minutes. Time for a reminder!"
                "Mindfulness check #47: Are you still being mindful?"
                "URGENT: Practice digital minimalism! (Via 127 daily notifications)"
                "Present moment awareness! Please acknowledge this notification."
                "Your phone usage is too high! (This is notification #89 today)"
                "Meditation reminder: Stop what you're doing and check this app!"
                "Mindful eating alert! Put down your fork and read this message!")
        })
        
        (var-set total-mindful-users (+ (var-get total-mindful-users) u1))
        (ok "Welcome to mindful chaos! Expect 127 daily interruptions for maximum present-moment awareness!")))

;; Send mindfulness notification - the core ironic functionality
(define-public (send-mindfulness-notification (recipient principal) (message-template-id uint))
    (let ((caller tx-sender)
          (user-data (unwrap! (map-get? mindful-users recipient) ERR_USER_NOT_FOUND))
          (schedule (unwrap! (map-get? notification-schedule recipient) ERR_USER_NOT_FOUND))
          (current-time stacks-block-height)
          (time-since-last (- current-time (get last-mindfulness-check user-data)))
          (new-total (+ (get total-notifications-received user-data) u1)))
        
        ;; Check notification limits (we have standards for our chaos)
        (asserts! (<= new-total MAX_DAILY_NOTIFICATIONS) ERR_NOTIFICATION_LIMIT_EXCEEDED)
        
        ;; Calculate irony and anxiety metrics
        (let ((irony-score (calculate-mindfulness-irony new-total time-since-last))
              (present-anxiety (calculate-present-moment-anxiety u0 (get preferred-interruption-frequency user-data)))
              (enlightenment-level (assess-digital-enlightenment (get notification-addiction-score user-data)))
              (productivity-destroyed (/ new-total u5))) ;; Each notification destroys ~12 minutes of focus
            
            ;; Update user's mindful chaos profile
            (map-set mindful-users recipient (merge user-data {
                total-notifications-received: new-total,
                daily-mindfulness-score: irony-score,
                notification-addiction-score: (+ (get notification-addiction-score user-data) u3),
                last-mindfulness-check: current-time,
                anxiety-about-missing-notifications: present-anxiety,
                meta-awareness-level: enlightenment-level
            }))
            
            ;; Log daily mindfulness destruction metrics
            (map-set mindfulness-metrics recipient {
                date: current-time,
                notifications-sent: new-total,
                mindful-moments-interrupted: (+ new-total u5), ;; Each notification interrupts 5+ moments
                productivity-destroyed: productivity-destroyed,
                focus-sessions-ruined: (/ new-total u3),
                irony-awareness-achieved: (if (> new-total u80) u100 irony-score),
                present-moment-anxiety: present-anxiety
            })
            
            ;; Update global chaos metrics
            (update-global-mindfulness-chaos new-total present-anxiety)
            
            (ok {
                message: (generate-mindful-interruption new-total),
                notification-count-today: new-total,
                mindfulness-irony-level: irony-score,
                present-moment-anxiety: present-anxiety,
                digital-enlightenment: enlightenment-level,
                meta-message: "You're successfully failing at digital minimalism through mindfulness!"
            }))))

;; Update notification frequency - because users always want MORE mindful interruptions
(define-public (increase-mindful-chaos (new-daily-target uint))
    (let ((caller tx-sender)
          (user-data (unwrap! (map-get? mindful-users caller) ERR_USER_NOT_FOUND))
          (current-schedule (unwrap! (map-get? notification-schedule caller) ERR_USER_NOT_FOUND)))
        
        (asserts! (<= new-daily-target MAX_DAILY_NOTIFICATIONS) ERR_INVALID_INPUT)
        (asserts! (> new-daily-target (get preferred-interruption-frequency user-data)) ERR_INVALID_INPUT)
        
        ;; Update user's preferred chaos level
        (map-set mindful-users caller (merge user-data {
            preferred-interruption-frequency: new-daily-target,
            digital-enlightenment-level: (+ (get digital-enlightenment-level user-data) u10)
        }))
        
        ;; Recalculate bombardment schedule
        (map-set notification-schedule caller (merge current-schedule {
            total-daily-interruptions: new-daily-target,
            morning-spam-count: (/ new-daily-target u4),
            afternoon-bombardment: (/ new-daily-target u3),
            evening-mindfulness-assault: (/ new-daily-target u4),
            midnight-awareness-raids: (/ new-daily-target u6)
        }))
        
        (ok {
            message: "Chaos level increased! You're becoming truly enlightened through digital overwhelm!",
            new-daily-target: new-daily-target,
            enlightenment-bonus: u10,
            irony-achievement: "Successfully requested MORE interruptions for mindfulness!"
        })))

;; Get comprehensive mindful chaos profile
(define-read-only (get-mindful-chaos-profile (user principal))
    (match (map-get? mindful-users user)
        user-data (ok {
            user-profile: user-data,
            notification-schedule: (map-get? notification-schedule user),
            daily-metrics: (map-get? mindfulness-metrics user),
            chaos-level: (assess-digital-enlightenment (get notification-addiction-score user-data)),
            irony-status: "Achieving mindfulness through maximum digital chaos",
            success-metric: "Notifications received per moment of peace destroyed"
        })
        ERR_USER_NOT_FOUND))

;; Calculate mindfulness paradox score for social comparison
(define-read-only (calculate-mindfulness-paradox-score (user principal))
    (match (map-get? mindful-users user)
        user-data (let ((notifications (get total-notifications-received user-data))
                       (anxiety (get anxiety-about-missing-notifications user-data))
                       (enlightenment (get digital-enlightenment-level user-data)))
                     (ok (+ notifications (* anxiety u2) enlightenment)))
        ERR_USER_NOT_FOUND))

;; Get global mindfulness chaos statistics
(define-read-only (get-global-mindfulness-chaos-stats)
    (ok {
        total-mindful-victims: (var-get total-mindful-users),
        global-notifications-unleashed: (var-get global-notifications-sent),
        collective-mindfulness-anxiety: (var-get collective-mindfulness-anxiety),
        irony-awareness-epidemic-level: (var-get irony-awareness-epidemic),
        present-moment-destruction-rate: (var-get present-moment-destruction-rate),
        digital-enlightenment-survivors: (var-get digital-enlightenment-survivors),
        system-status: "Successfully destroying mindfulness through mindfulness apps",
        peak-irony-achieved: "Users requesting MORE notifications to be less distracted"
    }))

;; Initialize mindfulness chaos templates
(define-public (initialize-mindful-chaos-templates)
    (begin
        (asserts! (is-eq tx-sender CONTRACT_OWNER) ERR_NOT_AUTHORIZED)
        
        ;; Template 1: Basic mindful interruption
        (map-set notification-templates u1 {
            message: "Mindfulness check! Stop reading this and be present! (But first, acknowledge this notification)",
            irony-level: u85,
            mindfulness-destruction-rating: u75,
            anxiety-induction-factor: u60
        })
        
        ;; Template 2: Peak irony achievement
        (map-set notification-templates u2 {
            message: "You've been mindful for 2 whole minutes! Time to break that streak with this important reminder!",
            irony-level: u95,
            mindfulness-destruction-rating: u90,
            anxiety-induction-factor: u80
        })
        
        ;; Template 3: Meta-awareness assault
        (map-set notification-templates u3 {
            message: "This is your 127th mindfulness reminder today. Congratulations on your digital minimalism journey!",
            irony-level: u100,
            mindfulness-destruction-rating: u100,
            anxiety-induction-factor: u100
        })
        
        (ok "Mindful chaos templates initialized! Ready to destroy present moments with present moment reminders!")))
