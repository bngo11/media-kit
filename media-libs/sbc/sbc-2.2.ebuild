# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Audio codec to connect bluetooth HQ audio devices as headphones or loudspeakers"
HOMEPAGE="https://git.kernel.org/?p=bluetooth/sbc.git"
SRC_URI="https://www.kernel.org/pub/linux/bluetooth/sbc-2.2.tar.xz -> sbc-2.2.tar.xz
"

LICENSE="GPL-2 LGPL-2.1"
SLOT="0"
KEYWORDS="*"
IUSE="static-libs"
RESTRICT="test"

BDEPEND="virtual/pkgconfig"

src_configure() {
	econf 		$(use_enable static-libs static) 		--disable-tester
}

src_install() {
	default
	find "${ED}" -name '*.la' -delete || die
}