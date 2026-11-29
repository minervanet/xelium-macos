# -*- bazel-starlark -*-
# Copyright 2026 The Helium Authors
# You can use, redistribute, and/or modify this source code under
# the terms of the GPL-3.0 license that can be found in the LICENSE file.
"""Siso backend config for BuildBuddy Cloud RBE.

Same shape as the Nativelink backend (remote generators only, Linux
workers), but pins Google's own Siso Chromium worker image (public GCR):
hermetic toolchains, modern Python, Node — everything generator and
compile actions need. BuildBuddy's default pool image is Ubuntu 16.04
(python3.6, too old for mojom bindings), and bare ubuntu:22.04 has no
python3 at all.
"""

load("@builtin//struct.star", "module")


def __platform_properties(ctx):
    properties = {
        "OSFamily": "Linux",
        "container-image": "docker://gcr.io/chops-public-images-prod/rbe/siso-chromium/linux@sha256:d7cb1ab14a0f20aa669c23f22c15a9dead761dcac19f43985bf9dd5f41fbef3a",
        "cpu_count": "1",
    }
    return {
        "default": properties,
        "large": properties,
    }


def __configs(ctx):
    return ["remote-generators"]


backend = module(
    "backend",
    platform_properties = __platform_properties,
    configs = __configs,
    minimum_remote_timeout = "7m",
    remote_python_bin = "/usr/bin/python3",
)
