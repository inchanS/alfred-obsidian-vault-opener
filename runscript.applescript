use framework "Foundation"
use framework "AppKit"

on run argv
    if (count of argv) is 0 then return
    set vaultTarget to item 1 of argv
    if vaultTarget is "" then return

    set nsStr to current application's NSString's stringWithString:vaultTarget
    set allowedChars to current application's NSCharacterSet's URLQueryAllowedCharacterSet()'s mutableCopy()
    allowedChars's removeCharactersInString:"&=?#+%"
    set encodedVault to (nsStr's stringByAddingPercentEncodingWithAllowedCharacters:allowedChars) as text

    set urlString to "obsidian://open?vault=" & encodedVault
    set obsidianURL to current application's NSURL's URLWithString:urlString
    if obsidianURL is missing value then
        error "유효하지 않은 Obsidian URL입니다: " & urlString
    end if

    set opened to current application's NSWorkspace's sharedWorkspace()'s openURL:obsidianURL
    if not opened then
        error "Obsidian 볼트를 열지 못했습니다: " & urlString
    end if
end run
