# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools flag-o-matic toolchain-funcs

DESCRIPTION="LibRaw is a library for reading RAW files obtained from digital photo cameras"
HOMEPAGE="https://www.libraw.org/ https://github.com/LibRaw/LibRaw"
SRC_URI="https://github.com/LibRaw/LibRaw/tarball/75d153244abb2e0cdbe0b0651743a6fefc26eebd -> LibRaw-0.22.3-75d1532.tar.gz"

LICENSE="LGPL-2.1 CDDL"
SLOT="0/${PV}"
KEYWORDS="*"
IUSE="examples hardened jpeg +lcms openmp zlib"

RDEPEND="
	jpeg? ( media-libs/libjpeg-turbo:= )
	lcms? ( >=media-libs/lcms-2.5:2 )
	zlib? ( sys-libs/zlib:= )
"
DEPEND="${RDEPEND}"
BDEPEND="virtual/pkgconfig"

DOCS=( Changelog.txt README.md )

post_src_unpack() {
	if [ ! -d "${S}" ]; then
		mv "${WORKDIR}"/LibRaw-* "${S}" || die
	fi
}

pkg_pretend() {
	[[ ${MERGE_TYPE} != binary ]] && use openmp && tc-check-openmp
}

pkg_setup() {
	[[ ${MERGE_TYPE} != binary ]] && use openmp && tc-check-openmp
}

src_prepare() {
	default
	eautoreconf
	if tc-is-clang && use openmp; then
		append-libs omp
	fi
}

src_configure() {
	use hardened && append-cppflags "-DLIBRAW_CALLOC_RAWSTORE"
	econf 		$(use_enable examples) 		$(use_enable jpeg) 		$(use_enable lcms) 		$(use_enable openmp) 		$(use_enable zlib)
}

src_install() {
	default
	find "${ED}" -type f -name '*.la' -delete || die
}