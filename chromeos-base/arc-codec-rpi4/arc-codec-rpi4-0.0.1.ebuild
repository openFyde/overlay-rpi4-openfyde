# Copyright (c) 2026 The Fyde OS Authors. All rights reserved.
# Distributed under the terms of the BSD

EAPI="7"

DESCRIPTION="Install ARC++ codec configuration for Raspberry Pi 5"
HOMEPAGE="http://fydeos.com"

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE=""
S="${WORKDIR}"

RDEPEND="!chromeos-base/arc-codec-software"

DEPEND="${RDEPEND}"

src_install() {
  # NOT ${ARC_VENDOR_DIR}: that staging path is only repacked into the ARC
  # vendor image by a board_specific_setup, and this board has none --
  # chromeos-base/android-container-tm installs a prebuilt vendor.raw.img
  # verbatim. These files instead reach /vendor/etc/ through the bind mounts
  # added to the container's config.json by project-fydroid's arc-base.bashrc
  # (005-add-media-codec-mounts.patch), gated on ARC_BOARD_MEDIA_CODEC which
  # this board sets in profiles/base/make.defaults.
  #
  # All three files must be installed: run_oci fails a bind mount whose source
  # is missing, which would stop the container from starting.
  insinto /usr/share/arc/media_codec
  doins "${FILESDIR}"/media_codecs.xml
  doins "${FILESDIR}"/media_codecs_c2.xml
  doins "${FILESDIR}"/media_codecs_performance_c2.xml
}
