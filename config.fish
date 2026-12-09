#zerotier
set -g ZT_NET [your-zerotier-netid]

function cst # or just type something
    if systemctl is-active --quiet zerotier-one
        if string match -q "*$ZT_NET*" (sudo zerotier-cli listnetworks 2>/dev/null)
            echo "zerotier connected"
            return 0
        end
    end

    sudo systemctl start zerotier-one; or return 1

    echo "connecting"
    for i in (seq 15)
        if sudo zerotier-cli info >/dev/null 2>&1
            echo "done"
            sudo zerotier-cli join $ZT_NET
            return
        end
	sleep 1
    end

    echo "error or something"
    return 1
end

function dist # or just type something
    if not systemctl is-active --quiet zerotier-one
        echo "zerotier disconected"
        return 0
    end

    sudo zerotier-cli leave $ZT_NET >/dev/null 2>&1

    echo "disconnecting..."
    sudo systemctl stop zerotier-one
end
