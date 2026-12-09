# TestRapport
In this rapport we will talk about what the plan is to test the script show terminal output as proof combined with a successfull usage of the script will show that the test pass successfully.

## Testing Methodoligie

Provided with this repo there is a test.sh. In this this test.sh what we do is provide the arguments given to a real version of this script and replay it into the script with ./venv append to the start of any directory to make sure that it correctly tests the behavoir of the program with the expacted places of the files being placed and being read.

## Terminal output ./test.sh
In the below sections is shown what the result looks like of a success full test.

```sh
lennard@fedoraHP:/home/lennard/Documenten/School/BedrijfsProject_IOT/PyInstallScriptDTBO git:(bashRewrite*) $ ./test.sh
allexport       off
braceexpand     on
emacs           off
errexit         on
errtrace        off
functrace       off
hashall         on
histexpand      off
history         off
ignoreeof       off
interactive-comments    on
keyword         off
monitor         off
noclobber       off
noexec          off
noglob          off
nolog           off
notify          off
nounset         on
onecmd          off
physical        off
pipefail        off
posix           on
privileged      off
verbose         off
vi              off
xtrace          off
+ '[' -f ./venv/tmp/dummy.addon.efi ']'
+ rm ./venv/tmp/dummy.addon.efi
+ mkdir -p ./venv/tmp
+ ukify build --output=./venv/tmp/dummy.addon.efi
Wrote unsigned venv/tmp/dummy.addon.efi
+ KVER=7.2.12-200.fc44.x86_64
+ KERNEL_IMAGE=./venv/usr/lib/modules/7.2.12-200.fc44.x86_64/vmlinuz
+ SRC_DIR=./venv/usr/lib/modules/7.2.12-200.fc44.x86_64/vmlinuz.extra.optional.d
+ mkdir -p ./venv/usr/lib/modules/7.2.12-200.fc44.x86_64/vmlinuz.extra.optional.d
+ cp ./venv/tmp/dummy.addon.efi ./venv/usr/lib/modules/7.2.12-200.fc44.x86_64/vmlinuz.extra.optional.d/
+ mkdir -p ./venv/etc/kernel
+ '[' -f ./venv/etc/kernel/uki-optional-addons ']'
+ rm ./venv/etc/kernel/uki-optional-addons
+ echo dummy.addon.efi
+ echo ontbreekt.addon.efi
+ export KERNEL_INSTALL_VERBOSE=1
+ KERNEL_INSTALL_VERBOSE=1
+ export KERNEL_INSTALL_LAYOUT=uki
+ KERNEL_INSTALL_LAYOUT=uki
+ ./95-uki-optional-addons.install
ERROR: not enough arguments
+ export KERNEL_INSTALL_BOOT_ROOT=./venv/boot/efi
+ KERNEL_INSTALL_BOOT_ROOT=./venv/boot/efi
+ export KERNEL_INSTALL_ENTRY_TOKEN=42c0fb1acfbd4bbc86ce44ea94d46a17
+ KERNEL_INSTALL_ENTRY_TOKEN=42c0fb1acfbd4bbc86ce44ea94d46a17
+ export KERNEL_IMAGE=./venv/usr/lib/modules/7.2.12-200.fc44.x86_64/vmlinuz
+ KERNEL_IMAGE=./venv/usr/lib/modules/7.2.12-200.fc44.x86_64/vmlinuz
+ ./95-uki-optional-addons.install add 7.2.12-200.fc44.x86_64 padding ./venv/usr/lib/modules/7.2.12-200.fc44.x86_64/vmlinuz
DEBUG: KERNEL_INSTALL_BOOT_ROOT:./venv/boot/efi
DEBUG: KERNEL_INSTALL_ENTRY_TOKEN:42c0fb1acfbd4bbc86ce44ea94d46a17 
DEBUG: KVER:7.2.12-200.fc44.x86_64 
DEBUG: CMD:add 
DEBUG: KERNEL_INSTALL_BOOT_ROOT:./venv/boot/efi
DEBUG: KERNEL_INSTALL_ENTRY_TOKEN:42c0fb1acfbd4bbc86ce44ea94d46a17 
DEBUG: KERNEL_IMAGE:./venv/usr/lib/modules/7.2.12-200.fc44.x86_64/vmlinuz 
DEBUG: ./venv/usr/lib/modules/7.2.12-200.fc44.x86_64/vmlinuz.extra.optional.d/dummy.addon.efi -> ./venv/boot/efi/EFI/Linux/42c0fb1acfbd4bbc86ce44ea94d46a17-7.2.12-200.fc44.x86_64.efi.extra.d/dummy.addon.efi
ERROR: 'ontbreekt.addon.efi' is listed in /etc/kernel/uki-optional-addons but missing in ./venv/usr/lib/modules/7.2.12-200.fc44.x86_64/vmlinuz.extra.optional.d
```

## Posix compliancie

To asure that we work on any shell and not just bash we make sure of this using shellcheck what this does is make sure that your written bash script is actually following the Posix spec and whill fail CI/CD for when it does which allows us to be more sure if there are any new problems that we can catch it early.

```sh
lennard@fedoraHP:/home/lennard/Documenten/School/BedrijfsProject_IOT/PyInstallScriptDTBO git:(bashRewrite*) $ shellcheck ./95-uki-optional-addons.install 
lennard@fedoraHP:/home/lennard/Documenten/School/BedrijfsProject_IOT/PyInstallScriptDTBO git:(bashRewrite*) $ 
lennard@fedoraHP:/home/lennard/Documenten/School/BedrijfsProject_IOT/PyInstallScriptDTBO git:(bashRewrite*) $ shellcheck install.sh 
lennard@fedoraHP:/home/lennard/Documenten/School/BedrijfsProject_IOT/PyInstallScriptDTBO git:(bashRewrite*) $ shellcheck test.sh 
lennard@fedoraHP:/home/lennard/Documenten/School/BedrijfsProject_IOT/PyInstallScriptDTBO git:(bashRewrite*) $ 
```

As you can see in the above terminal output the shellcheck tests pass succesfully.

### Shellcheck Expection

In `95-uki-optional-addons.install` we disabled this check because it was causing warnings for our shellcheck that me might have wanted to escape our charachters and it wasn't right but the way we did this was the right way so to avoid warning fluf its has been turned off. for this line.# shellcheck disable=SC1003


## Test Results

| Test  | Result |  Description    |
|-------|-----|-------|
| test.sh | success  | What we do in this test is as described above we run a version of the program through the same actions as the real program and see if anything weird is happening. All created files are the same as the expected result. |
| kernel-install -v   | success  | The script successfully reads the `/etc/kernel/uki-optional-addons` and puts the required files and warns when some files arent avaliable.   |
| Shellcheck | success | Shellcheck is automaticlly run on any shellscripts in this repo and checks if its correct and it has been shown that in the form of terminal output that all shellcheck pass without errors or warnings. and expections are documented. |
 