# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools

DESCRIPTION="Portable Network Graphics library"
HOMEPAGE="http://www.libpng.org/"
SRC_URI="https://github.com/pnggroup/libpng/tarball/cd952f49f95bb27154ae77dbb103032d95f6e580 -> libpng-1.6.59-cd952f4.tar.gz"

LICENSE="libpng2"
SLOT="0/16"
KEYWORDS="*"
IUSE="cpu_flags_arm_neon cpu_flags_x86_sse static-libs"

RDEPEND="sys-libs/zlib:="
DEPEND="${RDEPEND}"

post_src_unpack() {
	if [ ! -d "${S}" ]; then
		mv "${WORKDIR}"/pnggroup-* "${S}" || die
	fi
}

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	econf 		$(use_enable static-libs static) 		--enable-arm-neon=$(usex cpu_flags_arm_neon) 		--enable-intel-sse=$(usex cpu_flags_x86_sse)
}

src_install() {
	default
	find "${ED}" -type f -name '*.la' -delete || die
}