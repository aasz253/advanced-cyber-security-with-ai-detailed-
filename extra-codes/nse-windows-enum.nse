--=============================================================================
-- Custom NSE Script: Windows Server Enumeration
-- Author: Antony Sifuna
-- Description: Combines SMB OS discovery, share enumeration, and RDP info
-- Usage: nmap --script=nse-windows-enum -p 445,3389 <TARGET>
--=============================================================================

description = [[
Enumerates Windows Server information via SMB and RDP services.
]]

author = "Antony Sifuna"
license = "Same as Nmap -- See https://nmap.org/book/man-legal.html"
categories = {"discovery", "safe"}

local smb = require "smb"
local rdp = require "rdp-enum"

prerule = function()
    return true
end

action = function(host, port)
    local result = {}

    -- SMB Enumeration
    if port.number == 445 or port.number == 139 then
        local status, smb_result = smb.get_os(host)
        if status then
            result.smb_os = smb_result
        end

        local shares_status, shares = smb.list_shares(host)
        if shares_status then
            result.smb_shares = shares
        end
    end

    -- RDP Enumeration
    if port.number == 3389 then
        local rdp_status, rdp_info = rdp.get_info(host)
        if rdp_status then
            result.rdp_info = rdp_info
        end
    end

    return result
end
