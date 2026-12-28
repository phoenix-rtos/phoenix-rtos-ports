#!/usr/bin/env bash
:
#shellcheck disable=2034
{
	ports_api=1

	name="micro_ecc"
	commit="76fda53af41aed0a5b372227be65f69fcb502400"
	version_base="1.2.0"
	version="${version_base}+git.${commit:0:8}"
	desc="A small and fast ECDH and ECDSA implementation for 8-bit, 32-bit, and 64-bit processors."
	cpe23="cpe:2.3:a:micro-ecc_project:micro-ecc:${version_base}:*:*:*:*:*:*:*"

	source="https://github.com/kmackay/micro-ecc/archive"
	archive_filename=("micro-ecc-${commit}.tar.gz" "${commit}.tar.gz")

	src_path="micro-ecc-${commit}"

	size="90607"
	sha256="75fa48c2122e16d638971a8901c72c6262afa9dbfc15161958899c9f1efba221"
	license="BSD-2-Clause"
	license_file="LICENSE.txt"

	conflicts=""
	depends=""

	supports="phoenix>=3.3"

	unset -v version_base commit
}

p_prepare() {
	# No need to prepare
	true
}

p_build() {
	local -a cflagsArray
	IFS=" " read -r -a cflagsArray <<<"${CFLAGS:?}"
	cflagsArray+=(
		"-DuECC_OPTIMIZATION_LEVEL=2" # highest optimization level without assembly code
		"-DuECC_POSIX=1"              # use /dev/urandom as RNG source
	)
	(
		set -e
		"${CC:?}" "${cflagsArray[@]}" -I"${PREFIX_H:?}" -c uECC.c -o uECC.o
		"${AR:?}" rcs libuecc.a uECC.o
		install -p -t "${PREFIX_A:?}" libuecc.a
		install -p -t "${PREFIX_H:?}" uECC.h
	)
}
