# Makefile for ps-print lisp code

# This file is part of XEmacs.

# XEmacs is free software; you can redistribute it and/or modify it
# under the terms of the GNU General Public License as published by the
# Free Software Foundation; either version 2, or (at your option) any
# later version.

# XEmacs is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
# FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License
# for more details.

# You should have received a copy of the GNU General Public License
# along with XEmacs; see the file COPYING.  If not, write to
# the Free Software Foundation, Inc., 59 Temple Place - Suite 330,
# Boston, MA 02111-1307, USA.

# This XEmacs package contains independent single file lisp packages

VERSION = 1.14
AUTHOR_VERSION = 6.5.6
MAINTAINER = XEmacs Development Team <xemacs-beta@xemacs.org>
PACKAGE = ps-print
PKG_TYPE = regular
REQUIRES = text-modes xemacs-base
CATEGORY = standard

include ../../Local.rules.inc

ELCS = lpr.elc ps-print.elc ps-mule.elc

# Danger!  XEmacs.rules must *not* be included before this.
DATA_FILES = $(wildcard etc/$(PACKAGE)/*.ps)

EXTRA_SOURCES = README ps-print-20.new ps-print-21.new

DATA_DEST = $(PACKAGE)

PRELOADS = -eval "(setq ps-postscript-code-directory \"./etc/ps-print/\")"

ifeq ($(BUILD_WITHOUT_MULE),)
ELCS += ps-bdf.elc
endif

include ../../XEmacs.rules
