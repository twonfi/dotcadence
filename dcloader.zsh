# Dynamically load DotCadence shell plugins.
# On non-Debian systems, these paths can be set manually in $HOME/.zshenv.local.
#
#  Copyright (C) 2026 Cadence (twonum.org)
#  
#  This file is part of DotCadence.
#  
#  DotCadence is free software: you can redistribute it and/or modify
#  it under the terms of the GNU General Public License as published by
#  the Free Software Foundation, either version 3 of the License, or
#  (at your option) any later version.
#  
#  DotCadence is distributed in the hope that it will be useful,
#  but WITHOUT ANY WARRANTY; without even the implied warranty of
#  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#  GNU General Public License for more details.
#  
#  You should have received a copy of the GNU General Public License
#  along with DotCadence.  If not, see <https://www.gnu.org/licenses/>.
#
# SPDX-License-Identifier: GPL-3.0-only

dotcade_sys_type=unknown
if [[ -f /etc/os-release ]]; then
    if [[ "$(. /etc/os-release && echo "$ID")" == 'debian' ]] || [[ "$(. /etc/os-release && echo "$ID_LIKE")" == 'debian' ]]; then
        dotcade_sys_type=debian
    fi
fi

# Define plugins
dcplugins=(ZSH_AUTOSUGGESTIONS ZSH_SYNTAX)

# Set paths for plugins
if [[ "$dotcade_sys_type" == 'debian' ]]; then
    export DOTCADENCE_DCLOAD_ZSH_SYNTAX="/usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
    export DOTCADENCE_DCLOAD_ZSH_AUTOSUGGESTIONS="/usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi

# Load
for dcplugin in $dotcade_plugins; do
    dcpath="$(eval "echo \$DOTCADENCE_DCLOAD_$dcplugin")"
    source $dcpath
done

