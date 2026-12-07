#!/bin/sh
#  SDL_image:  An example image loading library for use with SDL
#  Copyright (C) 1997-2026 Sam Lantinga <slouken@libsdl.org>
#  Copyright (C) 2022-2026 Collabora Ltd
#
#  This software is provided 'as-is', without any express or implied
#  warranty.  In no event will the authors be held liable for any damages
#  arising from the use of this software.
#
#  Permission is granted to anyone to use this software for any purpose,
#  including commercial applications, and to alter it and redistribute it
#  freely, subject to the following restrictions:
#
#  1. The origin of this software must not be misrepresented; you must not
#     claim that you wrote the original software. If you use this software
#     in a product, an acknowledgment in the product documentation would be
#     appreciated but is not required.
#  2. Altered source versions must be plainly marked as such, and must not be
#     misrepresented as being the original software.
#  3. This notice may not be removed or altered from any source distribution.

set -eu

prefix=/
libdir=lib

progname=$0

while [ $# -gt 0 ]; do
  case $1 in
    -h)
      echo "Usage: $progname [--prefix|-p PREFIX] [--libdir|-l LIBDIR]"
      exit 0
      ;;
    -p|--prefix)
      prefix="$2"
      shift # past argument
      shift # past value
      ;;
    -l|--libdir)
      libdir="$2"
      shift # past argument
      shift # past value
      ;;
    *)
      echo "Unknown option $1"
      exit 1
      ;;
  esac
done

namespace=SDL3_image/

export LD_LIBRARY_PATH="$prefix/$libdir:${LD_LIBRARY_PATH:=}"
export SDL_AUDIO_DRIVER=dummy
export SDL_VIDEO_DRIVER=dummy

# Assert that we support all the formats that we think we should support

export SDL_IMAGE_ANIM_ANI=1
export SDL_IMAGE_ANIM_APNG=1
export SDL_IMAGE_ANIM_AVIFS=0
export SDL_IMAGE_ANIM_GIF=1
export SDL_IMAGE_ANIM_WEBP=1

export SDL_IMAGE_TEST_REQUIRE_LOAD_AVIF=0
export SDL_IMAGE_TEST_REQUIRE_LOAD_BMP=1
export SDL_IMAGE_TEST_REQUIRE_LOAD_CUR=1
export SDL_IMAGE_TEST_REQUIRE_LOAD_GIF=1
export SDL_IMAGE_TEST_REQUIRE_LOAD_ICO=1
export SDL_IMAGE_TEST_REQUIRE_LOAD_JPG=1
export SDL_IMAGE_TEST_REQUIRE_LOAD_JXL=0
export SDL_IMAGE_TEST_REQUIRE_LOAD_LBM=1
export SDL_IMAGE_TEST_REQUIRE_LOAD_PCX=1
export SDL_IMAGE_TEST_REQUIRE_LOAD_PNG=1
export SDL_IMAGE_TEST_REQUIRE_LOAD_PNM=1
export SDL_IMAGE_TEST_REQUIRE_LOAD_QOI=1
export SDL_IMAGE_TEST_REQUIRE_LOAD_SVG=1
export SDL_IMAGE_TEST_REQUIRE_LOAD_TGA=1
export SDL_IMAGE_TEST_REQUIRE_LOAD_TIF=1
export SDL_IMAGE_TEST_REQUIRE_LOAD_WEBP=1
export SDL_IMAGE_TEST_REQUIRE_LOAD_XPM=1
export SDL_IMAGE_TEST_REQUIRE_LOAD_XV=1

export SDL_IMAGE_TEST_REQUIRE_SAVE_JPG=1
export SDL_IMAGE_TEST_REQUIRE_SAVE_PNG=1

if [ -z "$(ginsttest-runner -d "$prefix/share" -l "$namespace")" ]; then
    echo "Error: no installed-tests found matching $namespace" >&2
    exit 1
fi

exec ginsttest-runner -d "$prefix/share" --tap "$namespace"
