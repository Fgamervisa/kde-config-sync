#!/bin/bash

USER_A="first user" #CHANGE THIS 
USER_B="second user" #CHANGE THIS

FILES_TO_SYNC=(
	".config/kglobalshortcutsrc" 
	".config/kdeglobals" 
	".config/plasmarc" 
	".config/kwinrc"
	".config/plasma-org.kde.plasma.desktop-appletsrc" 
)

LOCK="/dev/shm/kde_sync.lock"

if [ -f "$LOCK" ]; then 
	exit 0
fi

for FILE in "${FILES_TO_SYNC[@]}"; do
	PATH_A="/home/$USER_A/$FILE"
	PATH_B="/home/$USER_B/$FILE"

	A_FILE_TIME=$(stat -c %Y $PATH_A)
        B_FILE_TIME=$(stat -c %Y $PATH_B)	

	if [ $A_FILE_TIME -gt $B_FILE_TIME ]; then #if a is newer
		cp "$PATH_A" "$PATH_B"
		chown "$USER_B:$USER_B" "$PATH_B"
		DEST_USER="$USER_B"
		DEST_UID=$(id -u $USER_B)
	else # if b is newer
	       	cp "$PATH_B" "$PATH_A"
		chown "$USER_A:$USER_A" "$PATH_A"
		DEST_USER="$USER_A"
		DEST_UID=$(id -u $USER_A)
	fi
done

if [ -S "/run/user/$DEST_UID/bus" ]; then
    sudo -u "$DEST_USER" \
    DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$DEST_UID/bus \
    qdbus org.kde.kglobalaccel /kglobalaccel org.kde.kglobalaccel.reconfigure
fi
