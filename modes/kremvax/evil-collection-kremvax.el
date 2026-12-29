;; This buffer is for text that is not saved, and for Lisp evaluation.
;; To create a file, visit it with ‘M-RET f f’ and enter text in its buffer.


;;; evil-collection-kremvax.el --- Evil bindings for kremvax -*- lexical-binding: t -*-

(require 'evil-collection)
(require 'kremvax nil t)

;; modes
(defvar kremvax-browse-mode-map)

(defconst evil-collection-kremvax-maps
  '(kremvax-groups-mode-map
    kremvax-browse-mode-map
    kremvax-threads-mode-map
    kremvax-people-mode-map)
  "A list of mode maps used by kremvax")

(defun evil-collection-kremvax-setup ()
  "Set up `evil' bindings for `kremvax'."
  ;; kremvax-groups-mode
  (evil-set-initial-state 'kremvax-groups-mode 'normal)
  (evil-collection-define-key 'normal 'kremvax-groups-mode-map
    "=" #'kremvax-reading-mode          ; INFO: originally "/"
    "a" #'kremvax-post
    "B" #'kremvax-browse
    "J" #'kremvax-threads               ; INFO: originally "j"
    "n" #'kremvax-groups-next-unread
    "p" #'kremvax-groups-previous-unread
    "T" #'kremvax-people
    "U" #'kremvax-subscribe
    "u" #'kremvax-unsubscribe)
  (evil-collection-bind
   'kremvax-groups-mode-map
   'refresh     #'kremvax-sync
   'refresh-all #'kremvax-sync-details
   'action      #'kremvax-groups-open)

  ;; kremvax-browse-mode
  (evil-set-initial-state 'kremvax-browse-mode 'normal)
  (evil-collection-define-key 'normal 'kremvax-browse-mode-map
    "q"  #'kremvax-browse-quit
    "s"  #'kremvax-browse-scan
    "u"  #'kremvax-browse-toggle-subscription
    "\t" #'kremvax-browse-toggle)
  (evil-collection-bind
   'kremvax-browse-mode-map
   'refresh     #'kremvax-sync
   'refresh-all #'kremvax-sync-details
   'action      #'kremvax-browse-open)

  ;; kremvax-threads-mode
  (evil-set-initial-state 'kremvax-threads-mode 'normal)
  (evil-collection-define-key 'normal 'kremvax-threads-mode-map
    "=" #'kremvax-reading-mode  ; INFO originally "/"
    "a" #'kremvax-post
    "m" #'kremvax-mute-author
    "M" #'kremvax-mute-thread
    "N" #'kremvax-threads-next
    "n" #'kremvax-threads-next-unread
    "P" #'kremvax-threads-previous
    "p" #'kremvax-threads-previous-unread
    "q" #'kremvax-threads-quit
    "t" #'kremvax-trust-author
    "u" #'kremvax-threads-toggle-subscription
    "x" #'kremvax-distrust-author)
  (evil-collection-bind
   'kremvax-threads-mode-map
   'refresh     #'kremvax-sync
   'refresh-all #'kremvax-sync-details
   'action      #'kremvax-threads-open)

  ;; kremvax-people-mode
  (evil-set-initial-state 'kremvax-people-mode 'normal)
  (evil-collection-define-key 'normal 'kremvax-people-mode-map
    "+" #'kremvax-trust-deeper
    "-" #'kremvax-trust-shallower
    "m" #'kremvax-mute-author
    "M" #'kremvax-mute-thread
    "n" #'kremvax-people-next
    "p" #'kremvax-people-previous
    "T" #'kremvax-trust
    "t" #'kremvax-trust-author
    "W" #'kremvax-people-copy-npub
    "x" #'kremvax-distrust-author
    )
  (evil-collection-bind
   'kremvax-people-mode-map
   'refresh     #'kremvax-sync
   'refresh-all #'kremvax-sync-details
   'action      #'kremvax-people-open)
  )

(provide 'evil-collection-kremvax)
