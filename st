#!/usr/bin/env bash

# Optional manual workaround for clock skew inside WSL.
# Modern WSL normally synchronizes time automatically. Use this only when the
# WSL clock is wrong; it sets the system clock from the hardware/virtual RTC.
# It is not a permanent fix and may not resolve every clock-skew problem.
# Do not run automatically from shell startup or on non-WSL machines.
# Reference: https://ubuntu.com/wsl/docs/stable/explanation/time-sync/

echo 'Synchronizing the WSL system clock from the hardware/virtual RTC...'
sudo hwclock -s
