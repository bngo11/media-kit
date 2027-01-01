# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="AAC audio decoding library"
HOMEPAGE="https://github.com/knik0/faad2"
SRC_URI="https://github.com/knik0/faad2/tarball/e8e76f0a44db45aed773a3f62fe35a63c867a738 -> faad2-2.11.4-e8e76f0.tar.gz"

LICENSE="GPL-2+"
SLOT="0"
KEYWORDS="*"

post_src_unpack() {
	if [ ! -d "${S}" ]; then
		mv "${WORKDIR}"/knik0-* "${S}" || die
	fi
}

src_configure() {
	local mycmakeargs=(
		-DFAAD_BUILD_CLI=ON
	)
	cmake_src_configure
}