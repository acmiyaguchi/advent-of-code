;; aoc -- fetch and cache Advent of Code puzzle inputs.
;;
;; (aoc-input YEAR DAY) returns the input as a string. The first call
;; downloads it with your session cookie and caches it under
;; ~/.cache/aoc/YEAR/DD.txt; later calls read the cache.
;;
;; The session cookie is read from $AOC_SESSION, or failing that from the
;; first line of ~/.config/aoc/session.

(module aoc (aoc-input aoc-cache-path)

  (import scheme
          (chicken base)
          (chicken io)
          (chicken file)
          (chicken pathname)
          (chicken process-context)
          (chicken string)
          (chicken condition)
          http-client
          intarweb
          uri-common)

  (define user-agent
    "github.com/acmiyaguchi/chicken aoc egg (acmiyaguchi@gmail.com)")

  ;; (home-path '("a" "b") "file" "ext") => "$HOME/a/b/file.ext"
  (define (home-path dirs file #!optional ext)
    (make-pathname (cons (get-environment-variable "HOME") dirs) file ext))

  (define (pad2 n)
    (let ((s (number->string n)))
      (if (< n 10) (string-append "0" s) s)))

  (define (aoc-cache-path year day)
    (home-path (list ".cache" "aoc" (number->string year)) (pad2 day) "txt"))

  (define (session-cookie)
    (or (let ((v (get-environment-variable "AOC_SESSION")))
          (and v (not (string=? v "")) v))
        (let ((f (home-path '(".config" "aoc") "session")))
          (and (file-exists? f)
               (with-input-from-file f read-line)))
        (error 'aoc-input
               "no session cookie: set AOC_SESSION or write ~/.config/aoc/session")))

  (define (fetch year day)
    (let ((url (string-append "https://adventofcode.com/"
                              (number->string year)
                              "/day/" (number->string day) "/input")))
      (with-input-from-request
       (make-request
        uri: (uri-reference url)
        headers: (headers `((cookie ("session" . ,(session-cookie)))
                            (user-agent ,user-agent)
                            ;; Without this the server keeps the connection
                            ;; open and reading the body blocks until its
                            ;; keep-alive timeout (~60s) closes it.
                            (connection close))))
       #f
       ;; read-lines drops a trailing newline, if any.
       (lambda () (string-intersperse (read-lines) "\n")))))

  (define (aoc-input year day)
    (let ((path (aoc-cache-path year day)))
      (if (file-exists? path)
          (with-input-from-file path read-string)
          (let ((text (fetch year day)))
            (create-directory (pathname-directory path) #t)
            (with-output-to-file path (lambda () (display text)))
            text)))))
