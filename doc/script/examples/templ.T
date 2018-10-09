
SCRIPTNAME__T()
{
  # lop off "__T"
  local script_bn=${FUNCNAME%__T}
  (
    script_pn=$(readlink -f ../$script_bn)

    t1()
    {
      (
      set -x
      $script_pn ARGS_HERE
      )
    }

    ## main
    if [[ $1 =~ t[0-9] ]];then
      test=$1
      shift
    fi

    $test "$@"
  )
}

