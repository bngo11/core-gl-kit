# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit go-module

DESCRIPTION="NVIDIA container runtime toolkit"
HOMEPAGE="https://github.com/NVIDIA/nvidia-container-toolkit"

EGO_SUM=(
	"cyphar.com/go-pathrs v0.2.6"
	"cyphar.com/go-pathrs v0.2.6/go.mod"
	"github.com/!masterminds/semver/v3 v3.5.0"
	"github.com/!masterminds/semver/v3 v3.5.0/go.mod"
	"github.com/!n!v!i!d!i!a/go-nvlib v0.12.0"
	"github.com/!n!v!i!d!i!a/go-nvlib v0.12.0/go.mod"
	"github.com/!n!v!i!d!i!a/go-nvml v0.13.5-0"
	"github.com/!n!v!i!d!i!a/go-nvml v0.13.5-0/go.mod"
	"github.com/brianvoe/gofakeit/v7 v7.12.1"
	"github.com/brianvoe/gofakeit/v7 v7.12.1/go.mod"
	"github.com/containerd/log v0.1.0"
	"github.com/containerd/log v0.1.0/go.mod"
	"github.com/containerd/nri v0.12.5"
	"github.com/containerd/nri v0.12.5/go.mod"
	"github.com/containerd/ttrpc v1.2.7"
	"github.com/containerd/ttrpc v1.2.7/go.mod"
	"github.com/cyphar/filepath-securejoin v0.7.0"
	"github.com/cyphar/filepath-securejoin v0.7.0/go.mod"
	"github.com/fsnotify/fsnotify v1.7.0"
	"github.com/fsnotify/fsnotify v1.7.0/go.mod"
	"github.com/golang/protobuf v1.5.4"
	"github.com/golang/protobuf v1.5.4/go.mod"
	"github.com/google/go-cmp v0.7.0"
	"github.com/google/go-cmp v0.7.0/go.mod"
	"github.com/google/uuid v1.6.0"
	"github.com/google/uuid v1.6.0/go.mod"
	"github.com/knqyf263/go-plugin v0.9.0"
	"github.com/knqyf263/go-plugin v0.9.0/go.mod"
	"github.com/moby/sys/devices v0.1.1"
	"github.com/moby/sys/devices v0.1.1/go.mod"
	"github.com/moby/sys/mountinfo v0.7.4"
	"github.com/moby/sys/mountinfo v0.7.4/go.mod"
	"github.com/moby/sys/reexec v0.1.0"
	"github.com/moby/sys/reexec v0.1.0/go.mod"
	"github.com/moby/sys/symlink v0.3.0"
	"github.com/moby/sys/symlink v0.3.0/go.mod"
	"github.com/opencontainers/cgroups v0.1.2"
	"github.com/opencontainers/cgroups v0.1.2/go.mod"
	"github.com/opencontainers/runc v1.5.3"
	"github.com/opencontainers/runc v1.5.3/go.mod"
	"github.com/opencontainers/runtime-spec v1.3.0"
	"github.com/opencontainers/runtime-spec v1.3.0/go.mod"
	"github.com/pelletier/go-toml v1.9.5"
	"github.com/pelletier/go-toml v1.9.5/go.mod"
	"github.com/prometheus/procfs v0.21.1"
	"github.com/prometheus/procfs v0.21.1/go.mod"
	"github.com/sirupsen/logrus v1.10.2"
	"github.com/sirupsen/logrus v1.10.2/go.mod"
	"github.com/stretchr/testify v1.12.1"
	"github.com/stretchr/testify v1.12.1/go.mod"
	"github.com/tetratelabs/wazero v1.11.0"
	"github.com/tetratelabs/wazero v1.11.0/go.mod"
	"github.com/urfave/cli-altsrc/v3 v3.1.0"
	"github.com/urfave/cli-altsrc/v3 v3.1.0/go.mod"
	"github.com/urfave/cli/v3 v3.10.1"
	"github.com/urfave/cli/v3 v3.10.1/go.mod"
	"go.yaml.in/yaml/v3 v3.0.5"
	"go.yaml.in/yaml/v3 v3.0.5/go.mod"
	"golang.org/x/net v0.62.0"
	"golang.org/x/net v0.62.0/go.mod"
	"golang.org/x/sys v0.49.0"
	"golang.org/x/sys v0.49.0/go.mod"
	"golang.org/x/text v0.43.0"
	"golang.org/x/text v0.43.0/go.mod"
	"google.golang.org/genproto/googleapis/rpc v0.0.0-20261104224025-d1e00e9f33ab"
	"google.golang.org/genproto/googleapis/rpc v0.0.0-20261104224025-d1e00e9f33ab/go.mod"
	"google.golang.org/grpc v1.83.2"
	"google.golang.org/grpc v1.83.2/go.mod"
	"google.golang.org/protobuf v1.36.12"
	"google.golang.org/protobuf v1.36.12/go.mod"
	"tags.cncf.io/container-device-interface v1.1.2"
	"tags.cncf.io/container-device-interface v1.1.2/go.mod"
	"tags.cncf.io/container-device-interface/specs-go v1.1.1"
	"tags.cncf.io/container-device-interface/specs-go v1.1.1/go.mod"
)

go-module_set_globals

SRC_URI="https://github.com/NVIDIA/nvidia-container-toolkit/tarball/db855b90809e468140d046ffc94d7a94740f0516 -> nvidia-container-toolkit-1.20.3-db855b9.tar.gz
https://direct.funtoo.org/3e/06/b1/3e06b168349b46d1ff959f2c05fad64649da7475a54e30ec9a9d9608a6efa1a64745f9bf6075273da862c9ed5338f92e6a6c7ed86b910ec53000a88b93d5cbaa -> nvidia-container-toolkit-1.20.3-funtoo-go-bundle-167406717310aaf71f8f2a854a5149eaad1bdbdced974994c5fc54328ead86e48d612b650f62e957f93756d03476838c1a187bb7f491b5462668745716f80f99.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="*"
IUSE=""
S="${WORKDIR}/NVIDIA-nvidia-container-toolkit-db855b9"

RDEPEND="app-emulation/libnvidia-container"

DEPEND="${RDEPEND}"

BDEPEND="dev-lang/go"

src_compile() {
	emake binaries || die
}

src_install() {
	dobin "nvidia-container-runtime"
	dobin "nvidia-container-runtime-hook"
	dobin "nvidia-container-runtime.cdi"
	dobin "nvidia-container-runtime.legacy"
	dobin "nvidia-ctk"
	into "/usr/bin"
	insinto "/etc/nvidia-container-runtime"
	doins "${FILESDIR}/config.toml"
}

pkg_postinst() {
	elog "Your docker service must restart after install this package."
	elog "OpenRC: sudo rc-service docker restart"
	elog "You may need to edit your /etc/nvidia-container-runtime/config.toml"
	elog "file before running ${PN} for the first time."
	elog "For details, please see the NVIDIA docker manual page."
}
