function fastfetch --description "fastfetch with a random splash image"
    set -l img_dir ~/.config/fastfetch/img
    set -l images $img_dir/*
    if test (count $images) -gt 0
        set -l pick $images[(random 1 (count $images))]
        command fastfetch --logo "$pick" $argv
    else
        command fastfetch $argv
    end
end
