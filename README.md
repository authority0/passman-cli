# passman-cli
post quantum local password managment tooling \<in development\>

prerequisutes
- gcc
- age

to compile the password generator and additional helper scripts
```
./build.sh
```

compile the key generation utility
```
chmod +x key_gen.sh
./key_gen.sh
```

if you run into permission issues make sure to
```
chmod +x *.sh
```

its important to keep you private keys in a safe area by default they are stored in a sub folder named .private I highly recommend storing them offline on a hard drive or some place that is only accessed when you need to decrypt the password bank. its just good op-sec and it prevents bad actors from having immediate access to your post quantum encrypted data it kind of defeats the purpose. i will not be held legally liable for any miss use of this tooling (literally not even a binary ive made) and the licenses and usage terms from the software used still applies.

**MAKE SURE NOT TO ENCRYPT YOUR PRIVATE KEY**

happy programming!
