# The demo in the README: a real session of edgeemu against edgeemu.net.
# Record it from the root of the repository (needs vhs and network access):
#
#   vhs docs/demo.tape

Output docs/edgeemu.gif

Set Shell "bash"
Set FontSize 18
Set Width 1200
Set Height 520
Set Padding 24
Set TypingSpeed 45ms
Set Theme "Builtin Light"

Hide
Type "go build -o /tmp/edgeemu-demo/edgeemu ./cmd/edgeemu && export PATH=/tmp/edgeemu-demo:$PATH && clear"
Enter
Sleep 4s
Show

Type "edgeemu systems | head -6"
Sleep 400ms
Enter
Sleep 3s

Type 'edgeemu search "chrono trigger" -l 3'
Sleep 400ms
Enter
Sleep 5s

Type "clear"
Enter
Type "edgeemu search sonic -s sega-genesis -l 5 -c name,size,hash"
Sleep 400ms
Enter
Sleep 5s

Type "edgeemu search sonic -s sega-genesis -l 2 -c name,dls -f json"
Sleep 400ms
Enter
Sleep 5s

Type "clear"
Enter
Type "edgeemu dump -s atari-5200 -c name,size -f csv > atari-5200.csv"
Sleep 400ms
Enter
Sleep 12s
Type "head -4 atari-5200.csv"
Enter
Sleep 4s

Hide
Type "rm -f atari-5200.csv"
Enter
