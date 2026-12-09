# autoconnect-disconnect-zerotier
only support fish shell sorry
# in config.fish add:


"set -g ZT_NET [your-zero-tier-net-id]

function [js-type-sth]
    if systemctl is-active --quiet zerotier-one
        if string match -q "*$ZT_NET*" (sudo zerotier-cli listnetworks 2>/dev/null)
            echo "Connected"
            return 0
        end
    end

    sudo systemctl start zerotier-one; or return 1

    echo "wait..."
    for i in (seq 15)
        if sudo zerotier-cli info >/dev/null 2>&1
            echo "done"
            sudo zerotier-cli join $ZT_NET
            return
        end
	sleep 1
    end

    echo "oops"
    return 1
end

function [js-type-sth]
    if not systemctl is-active --quiet zerotier-one
        echo "closed"
        return 0
    end

    sudo zerotier-cli leave $ZT_NET >/dev/null 2>&1

    echo "closing..."
    sudo systemctl stop zerotier-one
end"

# kkkk
