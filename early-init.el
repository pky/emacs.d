;;; early-init.el --- init.el より前に読まれる設定  -*- lexical-binding: nil -*-
;; パッケージの有効化は init.el を読む前に行われるため、警告の抑制はここに置く。
;; 古いパッケージの lexical-binding クッキー欠落警告と、ネイティブコンパイルの警告を抑える。
(require 'warnings)
(add-to-list 'warning-suppress-types '(files))
(setq native-comp-async-report-warnings-errors 'silent)
;; PATH の emacsclient は別バージョンのことがあるので、起動中の Emacs と同じ
;; メジャーバージョンの emacs-plus があればそれを使う。なければ with-editor の自動検出に任せる。
(let ((client (format "/opt/homebrew/opt/emacs-plus@%d/bin/emacsclient" emacs-major-version)))
  (when (file-executable-p client)
    (setq with-editor-emacsclient-executable client)))
