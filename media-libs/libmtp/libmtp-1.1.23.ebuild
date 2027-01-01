# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit libtool udev user

DESCRIPTION="Implementation of Microsoft's Media Transfer Protocol (MTP)"
HOMEPAGE="https://libmtp.sourceforge.net/"
SRC_URI="https://github.com/libmtp/libmtp/releases/download/v1.1.23/libmtp-1.1.23.tar.gz -> libmtp-1.1.23.tar.gz"

LICENSE="LGPL-2.1"
SLOT="0/9"
KEYWORDS="*"
IUSE="+crypt doc examples static-libs"

RDEPEND="
	virtual/libiconv
	virtual/libusb:1
	crypt? ( dev-libs/libgcrypt:0= )
"
DEPEND="${RDEPEND}"
BDEPEND="
	sys-devel/gettext
	virtual/pkgconfig
	doc? ( app-doc/doxygen )
"

DOCS=( AUTHORS README TODO )

pkg_setup() {
	enewgroup plugdev
}

src_prepare() {
	default
	rm -f ChangeLog || die
	elibtoolize
}

src_configure() {
	econf 		$(use_enable static-libs static) 		$(use_enable doc doxygen) 		$(use_enable crypt mtpz) 		--with-udev="$(get_udevdir)" 		--with-udev-group=plugdev 		--with-udev-mode=0660
}

src_install() {
	default
	find "${ED}" -name '*.la' -delete || die
	if use examples; then
		docinto examples
		dodoc examples/*.{c,h,sh}
	fi
}