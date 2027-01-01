# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit flag-o-matic libtool toolchain-funcs

DESCRIPTION="A realtime MPEG 1.0/2.0/2.5 audio player for layers 1, 2 and 3"
HOMEPAGE="https://www.mpg123.org/"
SRC_URI="https://www.mpg123.de/download/mpg123-1.34.1.tar.bz2 -> mpg123-1.34.1.tar.bz2
"

LICENSE="GPL-2 LGPL-2.1"
SLOT="0"
KEYWORDS="*"
IUSE="alsa coreaudio int-quality ipv6 jack oss portaudio pulseaudio sdl cpu_flags_x86_3dnow cpu_flags_x86_3dnowext cpu_flags_x86_mmx cpu_flags_x86_sse"

RDEPEND="
	app-eselect/eselect-mpg123
	dev-libs/libltdl:0
	alsa? ( media-libs/alsa-lib )
	jack? ( virtual/jack )
	portaudio? ( media-libs/portaudio )
	pulseaudio? ( media-sound/pulseaudio )
	sdl? ( media-libs/libsdl )
"
DEPEND="${RDEPEND}"
BDEPEND="
	sys-devel/libtool
	virtual/pkgconfig
"

DOCS=( AUTHORS ChangeLog NEWS NEWS.libmpg123 README )

pkg_setup() {
	append-cflags -D_GNU_SOURCE
}

src_prepare() {
	default
	elibtoolize
}

src_configure() {
	local _audio=dummy
	local _output=dummy
	local _cpu=generic_fpu

	local flag
	for flag in portaudio sdl oss jack alsa pulseaudio coreaudio; do
		if use ${flag}; then
			_audio+=" ${flag/pulseaudio/pulse}"
			_output=${flag/pulseaudio/pulse}
		fi
	done

	use amd64 && _cpu=x86-64
	use x86 && _cpu=x86

	econf 		--with-optimization=0 		--with-audio="${_audio}" 		--with-default-audio=${_output} 		--with-cpu=${_cpu} 		--enable-network 		--enable-modules 		$(use_enable ipv6) 		--enable-int-quality=$(usex int-quality)
}

src_install() {
	default
	mv "${ED}"/usr/bin/mpg123{,-mpg123} || die
	find "${ED}" -type f -name '*.la' -delete || die
}

pkg_postinst() {
	eselect mpg123 update ifunset
}

pkg_postrm() {
	eselect mpg123 update ifunset
}