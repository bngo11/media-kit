# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3+ )

inherit flag-o-matic python-any-r1

DESCRIPTION="C library for reading and writing files containing sampled sound"
HOMEPAGE="https://libsndfile.github.io/libsndfile/"
SRC_URI="https://github.com/libsndfile/libsndfile/releases/download/1.2.2/libsndfile-1.2.2.tar.xz -> libsndfile-1.2.2.tar.xz"

LICENSE="LGPL-2.1"
SLOT="0"
KEYWORDS="*"
IUSE="alsa minimal sqlite test"
RESTRICT="!test? ( test )"

RDEPEND="
	!minimal? (
		media-libs/flac:=
		media-libs/libogg:=
		media-libs/libvorbis:=
		media-libs/opus:=
		media-sound/lame:=
		media-sound/mpg123:=
	)
	alsa? ( media-libs/alsa-lib:= )
	sqlite? ( dev-db/sqlite )
"
DEPEND="${RDEPEND}"
BDEPEND="
	${PYTHON_DEPS}
	virtual/pkgconfig
"

src_prepare() {
	default
	sed -i -e '/lossy_comp_test.*ogg_opus/d' tests/test_wrapper.sh.in || die
}

src_configure() {
	append-cflags -std=gnu17
	CONFIG_SHELL="${BROOT}"/bin/bash econf 		--disable-octave 		--disable-static 		--disable-werror 		--enable-full-suite 		$(use_enable !minimal external-libs) 		$(use_enable !minimal mpeg) 		$(use_enable alsa) 		$(use_enable sqlite) 		PYTHON="${EPYTHON}"
}

src_install() {
	default
	find "${ED}" -name '*.la' -delete || die
}