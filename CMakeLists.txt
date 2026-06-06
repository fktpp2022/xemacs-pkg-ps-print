# ps-print - Printing functions and utilities
cmake_minimum_required(VERSION 3.16)

if(NOT DEFINED XEMACS_PKG_INSTALL_PREFIX)
  project(xemacs-pkg-ps-print VERSION 1.14 LANGUAGES NONE)
  list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/../../cmake")
  find_package(XEmacs REQUIRED)
  include(XEmacsPackage)
  set(XEMACS_PKG_INSTALL_PREFIX "share/xemacs/xemacs-packages")
  set(XEMACS_PKG_SOURCE_DIR_ps-print "${CMAKE_CURRENT_SOURCE_DIR}" CACHE INTERNAL "")
endif()

file(GLOB _data_files "${CMAKE_CURRENT_SOURCE_DIR}/etc/ps-print/*.ps")

xemacs_add_package(
  NAME ps-print
  VERSION 1.14
  PKG_TYPE regular
  CATEGORY standard
  REQUIRES text-modes xemacs-base
  MAINTAINER "XEmacs Development Team <xemacs-beta@xemacs.org>"
  AUTHOR_VERSION 6.5.6

  ELCS
    lpr.elc ps-print.elc ps-mule.elc ps-bdf.elc

  PRELOADS -eval "(setq ps-postscript-code-directory \"./etc/ps-print/\")"

  EXTRA_SOURCES README ps-print-20.new ps-print-21.new

  DATA_FILES ${_data_files}
  DATA_DEST "ps-print"
)
