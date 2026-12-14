# Epic Elisp (and normal lisp 🤮) stuff
## Current Elisp stuff I've made
### preset.el
#### How to use
- ```(load ~/.../preset.el)``` <- put this in your ```init.el```
- Create a directory, to store your presets
- Create some presets, e.g. if you want a C one, create some file ```preset.c``` that contains the code you want.
- Call ```M-X preset-change-store RET``` to set the preset directory.
- Create some file, e.g. ```test.c```, then call ```M-X preset RET```. **WARNING: This will erase your current buffer**
- **WARNING: This will probably be buggy asf, I will fix any bugs later**
- You can call ```M-X preset-info RET``` to get some info about your presets, i.e. your current preset directory, and the number of presets loaded.
- **REQUIRES ```savehist.el```**
