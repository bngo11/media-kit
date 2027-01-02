# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit meson

DESCRIPTION="A portable abstraction library for DVD decryption"
HOMEPAGE="https://www.videolan.org/developers/libdvdcss.html"
SRC_URI="https://get.videolan.org/libdvdcss/1.6.0/libdvdcss-1.6.0.tar.xz -> libdvdcss-1.6.0.tar.xz
"

LICENSE="GPL-2"
SLOT="1.2"
KEYWORDS="*"
IUSE="doc"

BDEPEND="doc? ( app-doc/doxygen )"

src_configure() {
	local emesonargs=(
		-Ddefault_library=shared
		$(meson_use doc enable_docs)
	)
	meson_src_configure
}