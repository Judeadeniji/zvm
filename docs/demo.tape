Output docs/demo.gif

Set Shell "bash"
Set FontSize 15
Set Width 1000
Set Height 560
Set Padding 20
Set Theme "Catppuccin Mocha"
Set TypingSpeed 45ms

Hide
Type "export DEMO_ROOT=$(mktemp -d)"
Enter
Type "export ZVM_PATH=$DEMO_ROOT/zvm"
Enter
Type "mkdir -p $ZVM_PATH/versions/0.16.0 $ZVM_PATH/versions/0.17.0 $DEMO_ROOT/app-a $DEMO_ROOT/app-b"
Enter
Type "printf '#!/bin/sh\necho 0.16.0\n' > $ZVM_PATH/versions/0.16.0/zig && chmod +x $ZVM_PATH/versions/0.16.0/zig"
Enter
Type "printf '#!/bin/sh\necho 0.17.0\n' > $ZVM_PATH/versions/0.17.0/zig && chmod +x $ZVM_PATH/versions/0.17.0/zig"
Enter
Type `printf '.{ .name = .app_a, .version = "0.1.0", .minimum_zig_version = "0.16.0", .paths = .{"build.zig"} }\n' > $DEMO_ROOT/app-a/build.zig.zon`
Enter
Type "cp $(pwd)/zig-out/bin/zvm $ZVM_PATH/zvm && chmod +x $ZVM_PATH/zvm"
Enter
Type "export PATH=$ZVM_PATH/bin:$ZVM_PATH:$PATH"
Enter
Type "zvm setup >/dev/null && zvm use 0.17.0 >/dev/null"
Enter
Type "cd $DEMO_ROOT"
Enter
Type "export PS1='\[\e[36m\]~/projects\[\e[0m\] $ '"
Enter
Type "clear"
Enter
Show

Sleep 400ms
Type "zvm list"
Enter
Sleep 1.4s

Type "zvm doctor"
Enter
Sleep 2s

Type "cd app-a && zvm current && zig version"
Enter
Sleep 1.8s

Type "cd ../app-b && zvm pin ^0.17.0"
Enter
Sleep 1.4s

Type "zvm current && zig version"
Enter
Sleep 2.2s

Hide
Type "rm -rf $DEMO_ROOT"
Enter
