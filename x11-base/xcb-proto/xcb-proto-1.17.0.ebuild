# Distributed under the terms of the GNU General Public License v2

EAPI=7

PYTHON_COMPAT=( python3+ )

inherit python-r1

DESCRIPTION="X C-language Bindings protocol headers"
HOMEPAGE="https://xcb.freedesktop.org/ https://gitlab.freedesktop.org/xorg/proto/xcbproto"
SRC_URI="https://xorg.freedesktop.org/archive/individual/proto/xcb-proto-1.17.0.tar.xz -> xcb-proto-1.17.0.tar.xz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="*"

REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RDEPEND="
	${PYTHON_DEPS}
	!x11-proto/xcb-proto
"
BDEPEND="
	${PYTHON_DEPS}
	dev-libs/libxml2
"

src_configure() {
	# Don't bind configure to a single Python sitedir; xcbgen is installed
	# per-impl in src_install with python_get_sitedir.
	PYTHON=true econf
}

src_compile() {
	:
}

xcbgen_install() {
	emake -C xcbgen install DESTDIR="${D}" pythondir="$(python_get_sitedir)"
	python_optimize
}

src_install() {
	# Restrict SUBDIRS to avoid installing xcbgen with empty sitedir.
	emake install DESTDIR="${D}" SUBDIRS=src
	einstalldocs
	python_foreach_impl xcbgen_install
}