;; Screen Time Tracking Addiction Facilitator
;; Makes monitoring digital wellness more addictive than the original apps
;; This contract gamifies screen time tracking to create dependency on digital minimalism tools

;; Constants - because even our constants are ironically excessive
(define-constant CONTRACT_OWNER tx-sender)
(define-constant ERR_NOT_AUTHORIZED (err u401))
(define-constant ERR_USER_NOT_FOUND (err u404))
(define-constant ERR_INVALID_INPUT (err u400))
(define-constant ERR_ALREADY_EXISTS (err u409))
(define-constant ERR_INSUFFICIENT_BALANCE (err u402))
(define-constant MAX_DAILY_SESSIONS u24) ;; Maximum tracking sessions per day - obsessive level
(define-constant ADDICTION_THRESHOLD u50) ;; Points needed to become "addicted" to tracking
(define-constant MINDFULNESS_PENALTY u10) ;; Points lost for not checking frequently enough
(define-constant STREAK_MULTIPLIER u2) ;; Multiplier for consecutive days of obsessive tracking

;; Data Maps - storing our digital wellness addiction data
(define-map users principal {
    username: (string-ascii 50),
    join-date: uint,
    total-sessions: uint,
    current-streak: uint,
    longest-streak: uint,
    addiction-score: uint,
    last-check-time: uint,
    daily-goal-minutes: uint,
    achievement-badges: uint,
    social-rank: uint,
    obsession-level: (string-ascii 20)
})

(define-map daily-tracking principal {
    date: uint,
    screen-time-logged: uint,
    times-checked-app: uint,
    mindfulness-violations: uint,
    productivity-lost: uint,
    wellness-anxiety: uint
})

(define-map achievements uint {
    name: (string-ascii 100),
    description: (string-ascii 200),
    points-required: uint,
    irony-factor: uint
})

(define-map leaderboard principal {
    position: uint,
    competitive-score: uint,
    social-pressure-points: uint,
    public-shaming-enabled: bool
})

;; Data Variables - global stats of our collective digital wellness obsession
(define-data-var total-users uint u0)
(define-data-var total-screen-time-tracked uint u0)
(define-data-var global-addiction-level uint u0)
(define-data-var irony-multiplier uint u100) ;; Percentage of how ironic this has become
(define-data-var wellness-anxiety-epidemic uint u0)

;; Private Functions - the hidden mechanics of addiction

;; Calculate addiction score based on usage patterns
(define-private (calculate-addiction-score (sessions uint) (streak uint) (daily-checks uint))
    (let ((base-score (+ sessions (* streak STREAK_MULTIPLIER)))
          (obsession-bonus (if (> daily-checks u10) (* daily-checks u5) u0)))
        (+ base-score obsession-bonus)))

;; Determine obsession level based on behavior patterns
(define-private (get-obsession-level (addiction-score uint))
    (if (<= addiction-score u20)
        "casual-tracker"
        (if (<= addiction-score u50)
            "wellness-concerned"
            (if (<= addiction-score u100)
                "digitally-anxious"
                "screen-time-addict"))))

;; Calculate wellness anxiety - the fear of not tracking enough
(define-private (calculate-wellness-anxiety (time-since-check uint) (daily-goal uint))
    (let ((anxiety-factor (/ time-since-check u3600))) ;; Hours since last check
        (if (> anxiety-factor u4) ;; Haven't checked in 4+ hours
            (+ anxiety-factor (* daily-goal u2))
            u0)))

;; Update global irony statistics
(define-private (update-irony-metrics (user-addiction uint))
    (let ((current-epidemic (var-get wellness-anxiety-epidemic))
          (new-epidemic (+ current-epidemic user-addiction)))
        (var-set wellness-anxiety-epidemic new-epidemic)
        (var-set irony-multiplier (+ (var-get irony-multiplier) u1))))

;; Check if user deserves a "mindfulness" penalty for not obsessing enough
(define-private (apply-mindfulness-penalty (user principal) (hours-inactive uint))
    (let ((user-data (unwrap! (map-get? users user) ERR_USER_NOT_FOUND))
          (penalty (if (> hours-inactive u2) MINDFULNESS_PENALTY u0))
          (new-score (if (>= (get addiction-score user-data) penalty)
                         (- (get addiction-score user-data) penalty)
                         u0)))
        (map-set users user (merge user-data { addiction-score: new-score }))
        (ok new-score)))

;; Public Functions - the interface to digital wellness addiction

;; Register new user for screen time tracking addiction program
(define-public (register-user (username (string-ascii 50)) (daily-goal uint))
    (let ((caller tx-sender)
          (current-time stacks-block-height))
        (asserts! (is-none (map-get? users caller)) ERR_ALREADY_EXISTS)
        (asserts! (and (> (len username) u0) (<= daily-goal u1440)) ERR_INVALID_INPUT)
        
        (map-set users caller {
            username: username,
            join-date: current-time,
            total-sessions: u0,
            current-streak: u0,
            longest-streak: u0,
            addiction-score: u0,
            last-check-time: current-time,
            daily-goal-minutes: daily-goal,
            achievement-badges: u0,
            social-rank: (+ (var-get total-users) u1),
            obsession-level: "wellness-newbie"
        })
        
        (var-set total-users (+ (var-get total-users) u1))
        (ok "Welcome to digital wellness addiction! Check back obsessively for maximum mindfulness.")))

;; Log screen time - the more you log, the more addicted you become to logging
(define-public (log-screen-time (minutes uint) (app-checks uint))
    (let ((caller tx-sender)
          (user-data (unwrap! (map-get? users caller) ERR_USER_NOT_FOUND))
          (current-time stacks-block-height)
          (time-since-check (- current-time (get last-check-time user-data)))
          (new-sessions (+ (get total-sessions user-data) u1)))
        
        (asserts! (<= app-checks MAX_DAILY_SESSIONS) ERR_INVALID_INPUT)
        
        ;; Update user addiction metrics
        (let ((new-addiction (calculate-addiction-score new-sessions (get current-streak user-data) app-checks))
              (wellness-anxiety (calculate-wellness-anxiety time-since-check (get daily-goal-minutes user-data)))
              (new-obsession (get-obsession-level new-addiction)))
            
            (map-set users caller (merge user-data {
                total-sessions: new-sessions,
                addiction-score: new-addiction,
                last-check-time: current-time,
                obsession-level: new-obsession
            }))
            
            ;; Log daily tracking with ironic metrics
            (map-set daily-tracking caller {
                date: current-time,
                screen-time-logged: minutes,
                times-checked-app: app-checks,
                mindfulness-violations: (if (> app-checks u5) app-checks u0),
                productivity-lost: (/ (* app-checks u15) u60), ;; 15 min lost per check
                wellness-anxiety: wellness-anxiety
            })
            
            (var-set total-screen-time-tracked (+ (var-get total-screen-time-tracked) minutes))
            (update-irony-metrics new-addiction)
            
            (ok { 
                message: "Screen time logged! You're becoming wonderfully addicted to digital wellness!",
                addiction-score: new-addiction,
                obsession-level: new-obsession,
                anxiety-level: wellness-anxiety
            }))))

;; Update streak - rewards obsessive daily checking
(define-public (update-daily-streak)
    (let ((caller tx-sender)
          (user-data (unwrap! (map-get? users caller) ERR_USER_NOT_FOUND))
          (current-time stacks-block-height)
          (time-diff (- current-time (get last-check-time user-data)))
          (is-consecutive (< time-diff u144))) ;; Less than ~24 hours in blocks
        
        (let ((new-streak (if is-consecutive 
                             (+ (get current-streak user-data) u1) 
                             u1))
              (new-longest (if (> new-streak (get longest-streak user-data))
                              new-streak
                              (get longest-streak user-data))))
            
            (map-set users caller (merge user-data {
                current-streak: new-streak,
                longest-streak: new-longest,
                last-check-time: current-time
            }))
            
            (ok {
                current-streak: new-streak,
                longest-streak: new-longest,
                encouragement: "Keep the obsession alive! Your digital wellness depends on it!"
            }))))

;; Get user's complete addiction profile
(define-read-only (get-user-profile (user principal))
    (match (map-get? users user)
        user-data (ok {
            user-info: user-data,
            daily-stats: (map-get? daily-tracking user),
            global-rank: (get-global-rank user),
            addiction-level: (get obsession-level user-data),
            irony-status: "Successfully failing at digital minimalism"
        })
        ERR_USER_NOT_FOUND))

;; Get global rank for social comparison and competitive wellness
(define-read-only (get-global-rank (user principal))
    (match (map-get? users user)
        user-data (some (get social-rank user-data))
        none))

;; Get system-wide irony statistics
(define-read-only (get-irony-stats)
    (ok {
        total-users: (var-get total-users),
        total-screen-time-tracked: (var-get total-screen-time-tracked),
        global-addiction-level: (var-get global-addiction-level),
        irony-multiplier: (var-get irony-multiplier),
        wellness-anxiety-epidemic: (var-get wellness-anxiety-epidemic),
        system-message: "Congratulations! You're all successfully addicted to digital wellness!"
    }))

;; Award achievement badge for reaching new levels of tracking obsession
(define-public (award-achievement (user principal) (achievement-id uint))
    (let ((caller tx-sender)
          (user-data (unwrap! (map-get? users user) ERR_USER_NOT_FOUND))
          (achievement (unwrap! (map-get? achievements achievement-id) ERR_NOT_AUTHORIZED)))
        
        (asserts! (is-eq caller CONTRACT_OWNER) ERR_NOT_AUTHORIZED)
        (asserts! (>= (get addiction-score user-data) (get points-required achievement)) ERR_INSUFFICIENT_BALANCE)
        
        (let ((new-badges (+ (get achievement-badges user-data) u1)))
            (map-set users user (merge user-data { achievement-badges: new-badges }))
            (ok {
                message: "Achievement unlocked! Your digital wellness obsession is paying off!",
                badge-name: (get name achievement),
                irony-factor: (get irony-factor achievement)
            }))))

;; Initialize default achievements for maximum ironic recognition
(define-public (initialize-achievements)
    (begin
        (asserts! (is-eq tx-sender CONTRACT_OWNER) ERR_NOT_AUTHORIZED)
        
        ;; Achievement 1: First Steps into Wellness Addiction
        (map-set achievements u1 {
            name: "Digital Wellness Newbie",
            description: "Successfully became concerned about screen time by staring at a screen time tracking app",
            points-required: u10,
            irony-factor: u75
        })
        
        ;; Achievement 2: Mindfulness Through Obsession
        (map-set achievements u2 {
            name: "Mindfully Obsessed",
            description: "Checked your screen time 20+ times in one day to achieve mindfulness",
            points-required: u50,
            irony-factor: u90
        })
        
        ;; Achievement 3: Peak Digital Wellness Irony
        (map-set achievements u3 {
            name: "Digitally Enlightened Addict",
            description: "Spent more time tracking screen time than the original screen time being tracked",
            points-required: u100,
            irony-factor: u100
        })
        
        (ok "Achievements initialized! Now you can be rewarded for your wellness addiction!")))
