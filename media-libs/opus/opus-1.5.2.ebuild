# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit flag-o-matic

DESCRIPTION="Open codec for interactive speech and music transmission over the Internet"
HOMEPAGE="https://opus-codec.org/"
SRC_URI="https://github.com/xiph/opus/releases/download/v1.5.2/opus-1.5.2.tar.gz -> opus-1.5.2.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="*"
IUSE="custom-modes debug doc hardened static-libs cpu_flags_x86_sse cpu_flags_arm_neon"

BDEPEND="
	doc? (
		app-doc/doxygen
		media-gfx/graphviz
	)
"

src_configure() {
	local myeconfargs=(
		$(use_enable custom-modes)
		$(use_enable debug assertions)
		$(use_enable doc)
		$(use_enable hardened hardening)
		$(use_enable static-libs static)
		$(use_enable cpu_flags_x86_sse intrinsics)
	)
	if is-flagq -ffast-math || is-flagq -Ofast; then
		myeconfargs+=( --enable-float-approx )
	fi
	econf "${myeconfargs[@]}"
}

src_install() {
	default
	find "${ED}" -name '*.la' -delete || die
}