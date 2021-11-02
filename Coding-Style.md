This document outlines coding style guidelines for hypre.

The coding style for hypre was based originally on those developed in the ISE project in CASC in 1998, but it was not enforced until now.

### Indentation
Indentation is automated using [Artistic Style](http://astyle.sourceforge.net/) (`astyle`) with configuration file [`src/config/astylerc`](https://github.com/hypre-space/hypre/blob/style/src/config/astylerc).  The basic style used is [Allman](https://en.wikipedia.org/wiki/Indentation_style#Allman_style) with 3 spaces of indentation and a maximum line length of 100 characters.

Developers are encouraged to install `astyle` and use it before committing new code.  To do this, ensure that `astyle` is in your path and run the [`src/config/astyle-apply.sh`](https://github.com/hypre-space/hypre/blob/style/src/config/astyle-apply.sh) script as follows (for example) from the `src` directory (note that the script will also generate the `_hypre_*.h` header files):

    config/astyle-apply.sh .

Also consider installing the `pre-commit` git hook in [`src/config/githooks`](https://github.com/hypre-space/hypre/tree/style/src/config/githooks) to do this automatically on each `git commit`.
