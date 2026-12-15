#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

# The release asset is a gzipped static binary: download it and unpack it
# as $install_dir/solidping.
_solidping_setup_binary() {
    ynh_setup_source --dest_dir="$install_dir" --full_replace
    gunzip --force "$install_dir/solidping.gz"
    chmod 750 "$install_dir/solidping"
    chown -R "$app:$app" "$install_dir"
}
