;;; evil-collection-kremvax.el --- Evil bindings for kremvax -*- lexical-binding: t -*-

(require 'evil-collection)
(require 'kremvax nil t)

(defconst evil-collection-kremvax-maps
  '(kremvax-browse-mode-map
    ;; kremvax-compose-mode-map ; is omitted, because no bindings were added.
    kremvax-groups-mode-map
    kremvax-likes-mode-map
    kremvax-people-mode-map
    kremvax-post-mode-map
    kremvax-replies-mode-map
    kremvax-thread-mode-map
    kremvax-threads-mode-map)
  "A list of mode maps used by kremvax")

;; The RET key in kremvax-thread-mode buffers has to behave
;; differently depending on whether it's displaying the
;; thread as a tree or not.
(defun evil-collection-kremvax-thread-return (&optional event)
  "Handle action EVENT conditionally based on buffer state.
When `kremvax--tree' is true, dispatch to `kremvax-thread-toggle'.
When it's false, dispatch to `goto-address-at-point'."
  (interactive)
  (if kremvax--tree
      (kremvax-thread-toggle)
    (goto-address-at-point event)))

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

  ;; kremvax-replies-mode
  (evil-set-initial-state 'kremvax-replies-mode 'normal)
  (evil-collection-define-key 'normal 'kremvax-replies-mode-map
    "M" #'kremvax-mute-thread
    "N" #'kremvax-replies-next
    "P" #'kremvax-replies-previous
    "m" #'kremvax-mute-author
    "n" #'kremvax-replies-next-unread
    "p" #'kremvax-replies-previous-unread
    "q" #'kremvax-replies-quit
    "t" #'kremvax-trust-author
    "x" #'kremvax-distrust-author)
  (evil-collection-bind
   'kremvax-replies-mode-map
   'refresh     #'kremvax-sync
   'refresh-all #'kremvax-sync-details
   'action      #'kremvax-replies-open)

  ;; kremvax-likes-mode
  (evil-set-initial-state 'kremvax-likes-mode 'normal)
  (evil-collection-define-key 'normal 'kremvax-likes-mode-map
    "L" #'kremvax-who-likes
    "M" #'kremvax-mute-thread
    "N" #'kremvax-likes-next
    "P" #'kremvax-likes-previous
    "m" #'kremvax-mute-author
    "n" #'kremvax-likes-next-new
    "p" #'kremvax-likes-previous-new
    "q" #'kremvax-likes-quit
    "t" #'kremvax-trust-author
    "x" #'kremvax-distrust-author)
  (evil-collection-bind
   'kremvax-likes-mode-map
   'refresh     #'kremvax-sync
   'refresh-all #'kremvax-sync-details
   'action      #'kremvax-likes-open)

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
    "=" #'kremvax-reading-mode          ; INFO originally "/"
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

  ;; kremvax-thread-mode
  (evil-set-initial-state 'kremvax-thread-mode 'normal)
  (evil-collection-define-key 'normal 'kremvax-thread-mode-map
    "A" #'kremvax-thread-toggle-all
    "C" #'kremvax-delete-post
    "F" #'kremvax-reply-with-quote
    "L" #'kremvax-who-likes
    "M" #'kremvax-mute-thread
    "N" #'kremvax-thread-next-post
    "P" #'kremvax-thread-previous-post
    "R" #'kremvax-reply-with-quote
    "S" #'kremvax-scan-group
    "T" #'kremvax-thread-toggle-tree
    "W" #'kremvax-thread-copy-npub
    "^" #'kremvax-thread-parent
    "a" #'kremvax-thread-post
    "f" #'kremvax-thread-reply
    "+" #'kremvax-like-post             ; INFO: originally "l"
    "m" #'kremvax-mute-author
    "n" #'kremvax-thread-next-new
    "p" #'kremvax-thread-previous-new
    "r" #'kremvax-reply
    "t" #'kremvax-trust-author
    "w" #'kremvax-thread-copy-id
    "x" #'kremvax-distrust-author
    )
  (evil-collection-bind
   'kremvax-thread-mode-map
   'refresh     #'kremvax-sync
   'refresh-all #'kremvax-sync-details
   'action      #'evil-collection-kremvax-thread-return)

  ;; kremvax-post-mode
  (evil-set-initial-state 'kremvax-post-mode 'normal)
  (evil-collection-define-key 'normal 'kremvax-post-mode-map
    "A" #'kremvax-thread-toggle-all
    "C" #'kremvax-delete-post
    "F" #'kremvax-reply-with-quote
    "L" #'kremvax-who-likes
    "M" #'kremvax-mute-thread
    "N" #'kremvax-thread-next-post
    "P" #'kremvax-thread-previous-post
    "R" #'kremvax-reply-with-quote
    "S" #'kremvax-scan-group
    "T" #'kremvax-thread-toggle-tree
    "W" #'kremvax-thread-copy-npub
    "^" #'kremvax-thread-parent
    "a" #'kremvax-post
    "f" #'kremvax-reply
    "+" #'kremvax-like-post             ; INFO: originally "l"
    "m" #'kremvax-mute-author
    "n" #'kremvax-thread-next-new
    "p" #'kremvax-thread-previous-new
    "q" #'kremvax-thread-quit
    "r" #'kremvax-reply
    "t" #'kremvax-trust-author
    "w" #'kremvax-thread-copy-id
    "x" #'kremvax-distrust-author)
  (evil-collection-bind
   'kremvax-post-mode-map
   'refresh     #'kremvax-sync
   'refresh-all #'kremvax-sync-details
   'action      #'goto-address-at-point
   )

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
