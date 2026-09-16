# SPDX-License-Identifier: Apache-2.0

set(COMPILER clang)
set(TOOLCHAIN_VARIANT_COMPILER llvm CACHE STRING "compiler used by the toolchain variant" FORCE)
set(LINKER ld)
set(BINTOOLS gnu)


zephyr_get(LLVM_TOOLCHAIN_PATH)
if(NOT LLVM_TOOLCHAIN_PATH)
  get_filename_component(_sof_llvm_auto_prefix "${CMAKE_CURRENT_LIST_DIR}/../../../.." ABSOLUTE)
  if(EXISTS "${_sof_llvm_auto_prefix}/bin/clang")
    set(LLVM_TOOLCHAIN_PATH "${_sof_llvm_auto_prefix}" CACHE PATH "Path to SOF LLVM toolchain")
  endif()
  unset(_sof_llvm_auto_prefix)
endif()
if(LLVM_TOOLCHAIN_PATH)
  set(TOOLCHAIN_HOME ${LLVM_TOOLCHAIN_PATH}/bin/)
endif()

# When using the Zephyr SDK as our binutils provider, the SDK sysroot contains
# both newlib and picolibc headers. Advertise this to Kconfig so that
# PICOLIBC_SUPPORTED / NEWLIB_LIBC_SUPPORTED are set *before* kconfig.cmake
# runs (generic.cmake is loaded via FindHostTools during the dts phase, whereas
# target.cmake is loaded much later via FindTargetTools in the kernel phase).
set(TOOLCHAIN_HAS_PICOLIBC y CACHE INTERNAL "True if toolchain supports picolibc")
set(TOOLCHAIN_HAS_NEWLIB   y CACHE INTERNAL "True if toolchain supports newlib")
