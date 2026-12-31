# trials-here.sh TRIALS HOUND TOOLCHAIN LOG: the trials of the worktree `cargo`, here.
B=/WORK/lead
cd $B/cargo/hound/trials && RUSTUP_TOOLCHAIN=$3 timeout 1500 $B/cargo-out/$1 $B/cargo-out/$2 > $B/logs/$4 2>&1; echo "ended with $?" >> $B/logs/$4
grep -a -E "^(A trap is unfair|Hound failed|No trap catches|Only rm -rf|Not there yet|Hound can do this now|hound-trials:|ended with)" $B/logs/$4 | cut -c1-400
