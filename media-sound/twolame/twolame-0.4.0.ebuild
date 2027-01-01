# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="An optimised MPEG Audio Layer 2 (MP2) encoder"
HOMEPAGE="https://www.twolame.org"
SRC_URI="https://github.com/njh/twolame/releases/download/0.4.0/twolame-0.4.0.tar.gz -> twolame-0.4.0.tar.gz"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="*"
IUSE="+sndfile static-libs test"
REQUIRED_USE="test? ( sndfile )"
RESTRICT="!test? ( test )"

RDEPEND="sndfile? ( >=media-libs/libsndfile-1.0.25 )"
DEPEND="${RDEPEND}"
BDEPEND="
	virtual/pkgconfig
	test? ( dev-lang/perl )
"

src_configure() {
	econf 		$(use_enable sndfile) 		$(use_enable static-libs static)
}

src_install() {
	default
	find "${ED}" -type f -name "*.la" -delete || die
}