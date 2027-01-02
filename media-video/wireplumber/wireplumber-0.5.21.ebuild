# Distributed under the terms of the GNU General Public License v2

EAPI=7

# 1. Please regularly check (even at the point of bumping) Fedora's packaging
# for needed backports at https://src.fedoraproject.org/rpms/wireplumber/tree/rawhide
#
# 2. Keep an eye on git master (for both PipeWire and WirePlumber) as things
# continue to move quickly. It's not uncommon for fixes to be made shortly
# after releases.

LUA_COMPAT=( lua5-{3,4} )

inherit dinit lua-single meson systemd

#SRC_URI="https://gitlab.freedesktop.org/pipewire/${PN}/-/archive/${PV}/${P}.tar.bz2"
SRC_URI="https://gitlab.freedesktop.org/pipewire/wireplumber/-/archive/0.5.21/wireplumber-0.5.21.tar.bz2 -> wireplumber-0.5.21.tar.bz2"
KEYWORDS="*"

DESCRIPTION="Replacement for pipewire-media-session"
HOMEPAGE="https://gitlab.freedesktop.org/pipewire/wireplumber"

LICENSE="MIT"
SLOT="0"
IUSE="test"

REQUIRED_USE="
	${LUA_REQUIRED_USE}
"

RESTRICT="!test? ( test )"

# introspection? ( dev-libs/gobject-introspection ) is valid but likely only used for doc building
BDEPEND="
	dev-libs/glib
	dev-util/gdbus-codegen
	sys-devel/gettext
	test? ( sys-apps/dbus )
"

DEPEND="
	${LUA_DEPS}
	>=dev-libs/glib-2.62
	>=media-video/pipewire-0.3.68:=
	virtual/libintl
	sys-auth/elogind
"

# Any dev-lua/* deps get declared like this inside RDEPEND:
#	$(lua_gen_cond_dep '
#		dev-lua/<NAME>[${LUA_USEDEP}]
#	')
RDEPEND="${DEPEND}
"

DOCS=( {NEWS,README}.rst )

PATCHES=(
#	"${FILESDIR}"/${PN}-0.4.15-config-disable-sound-server-parts.patch # defer enabling sound server parts to media-video/pipewire
)

src_configure() {
	local emesonargs=(
		-Ddaemon=true
		-Dtools=true
		-Dmodules=true
		-Ddoc=disabled # Ebuild not wired up yet (Sphinx, Doxygen?)
		-Dintrospection=disabled # Only used for Sphinx doc generation
		-Dsystem-lua=true # We always unbundle everything we can
		-Dsystem-lua-version=$(ver_cut 1-2 $(lua_get_version))
		-Delogind=enabled
		-Dsystemd=disabled
		-Dsystemd-system-service=false # Matches upstream
		-Dsystemd-user-service=false
		-Dsystemd-system-unit-dir=None
		-Dsystemd-user-unit-dir=None
		$(meson_use test tests)
		$(meson_use test dbus-tests)
	)

	meson_src_configure
}

src_install() {
	meson_src_install

	exeinto /etc/user/init.d
	newexe "${FILESDIR}/wireplumber.initd" wireplumber

	# Chimera-style dinit user service
	dinit_newuser "${FILESDIR}/wireplumber.user.dinit" wireplumber
	dinit_enable_user wireplumber
}

pkg_postinst() {
	ewarn "Switch to WirePlumber will happen the next time pipewire-launcher"
	ewarn "is started (a replacement for directly calling pipewire binary)."
	ewarn
	ewarn "Please ensure that ${EROOT}/etc/pipewire/pipewire.conf either does not exist"
	ewarn "or, if it does exist, that any reference to"
	ewarn "${EROOT}/usr/bin/pipewire-media-session is commented out (begins with a #)."
}