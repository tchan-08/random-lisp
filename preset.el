;;; -*- lexical-binding: t -*-

;;ok this was fun lol

(defvar preset-store "~/emacs-presets" "Directory location to store presets")

(defun preset-info ()
  "Reveals information about the current preset directory, and the number of presets loaded"
  (interactive)
  (let ((n_files (length (directory-files preset-store))))
    (if (>= n_files 2)
      (message
       "Store directory: %s | %d preset(s) loaded" preset-store (- n_files 2)) ;;directory-files counts the . and .. as well, so we need to account for that
      (message
       "Store directory: %s | 0 preset(s) loaded" preset-store)
        )
  ))

(defun preset-change-store (store)
  "Set the preset store directory to the input"
  (interactive "DSelect new preset directory: ") ;;prompt user for new preset store
  (setq preset-store store)
  (message "New directory %s assigned for presets!" store)
  )

(defun preset ()
  "This function allows you to insert preset code into a current buffer depending on the file type, with presetsstored at the passed in directory"
  (interactive)
  (if (y-or-n-p "This will clear the current buffer. Continue?")
      (let* ((file_name (buffer-name)) ;;retrieve the full file name
             (file_type (file-name-extension file_name)) ;;retrieve the file extension e.g. "el"
             (regex (concat "\\." (regexp-quote file_type) "$"))) ;;get the regex for the lookup
        (let ((files (directory-files-recursively preset-store regex)))
          (cond
           ((= 0 (length files))
            (user-error
             (format "Error: No .%s files detected in /%s" file_type preset-store)))
           ((> (length files) 1)
            (let ((choice (completing-read
                           (format "Multiple presets of type .%s detected, select one: " file_type)
                           files)))
              (setq files (list choice))
              )
            ))
          (erase-buffer) ;;remove all the old stuff in the file
          (insert-file-contents (car files)) ;;copy and paste the preset into current buffer
          (message "Success: Preset of type .%s inserted into %s!" file_type file_name)
          )
        )
    (message "Preset cancelled.")
      )
  )
