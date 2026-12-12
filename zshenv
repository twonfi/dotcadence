# Load DotCadence environment variables and Zsh variables.
# May be overridden in "$HOME/.zshenv.local" using the same format as $DOTCADENCE/env.
#
#  Copyright (C) 2026 Cadence (twonum.org)
#  DotCadence is distributed WITHOUT ANY WARRANTY.
#
# SPDX-License-Identifier: GPL-3.0-only

export DOTCADENCE_BOOTSTRAP="$HOME/dotcadence/env"
set -a
. $DOTCADENCE_BOOTSTRAP
set +a

export DOTCADENCE_ZSHENV_LOCAL="$HOME/.zshenv.local"

# Allow overrides
if [[ -f $DOTCADENCE_ZSHENV_LOCAL ]]; then
    set -a
    . "$HOME/.zshenv.local"
    set +a
fi

