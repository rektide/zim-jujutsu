(( ${+commands[jj]} )) || return

local _zim_jj_dir=${0:h}

() {
  local command=${commands[jj]}
  local compfile=$1/functions/_jj
  if [[ ! -e $compfile || $compfile -ot $command ]]; then
    COMPLETE=zsh $command >| $compfile
    print -u2 -PR "* Detected a new version of 'jj'. Regenerated completions."
  fi
} "$_zim_jj_dir"
