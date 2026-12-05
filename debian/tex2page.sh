#!/bin/sh
# Run the Common Lisp version of TeX2page.  Upstream's script selects
# the Lisp implementation from $LISP; Debian defaults it to ECL, which
# this package depends on.  The TeX2page macro files are found via
# TEX2PAGEINPUTS even when kpsewhich is not available.

: "${LISP:=ecl}"
export LISP
TEX2PAGEINPUTS="${TEX2PAGEINPUTS:+$TEX2PAGEINPUTS:}/usr/share/texmf/tex/generic/tex2page"
export TEX2PAGEINPUTS
exec sh /usr/share/tex2page/tex2page.lisp "$@"
