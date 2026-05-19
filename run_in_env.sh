#!/bin/bash
export LD_LIBRARY_PATH=/nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib:/nix/store/2kdz3m7ic8w226pcvkz1dlg169v91p6a-zlib-1.3.2/lib:/nix/store/1fy4004v7q0xi6c5jrr7ld2dinh22vy7-libglvnd-1.7.0/lib:/nix/store/d864rlg855kf2hnnnfdzcx54grp8n10x-glib-2.86.3/lib:$LD_LIBRARY_PATH
# Use absolute path for venv
source /home/ayin/projs/robustsam/venv/bin/activate
exec "$@"
