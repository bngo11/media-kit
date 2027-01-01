# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="The Ogg media file format library"
HOMEPAGE="https://xiph.org/ogg/"
SRC_URI="https://github.com/xiph/ogg/releases/download/v1.3.6/libogg-1.3.6.tar.xz -> libogg-1.3.6.tar.xz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="*"
IUSE="static-libs"

src_configure() {
	econf $(use_enable static-libs static)
}

src_install() {
	default
	find "${ED}" -type f -name "*.la" -delete || die
}