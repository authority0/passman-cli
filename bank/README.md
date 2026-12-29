Hello welcome to the password bank this houses all of your passwords and emails associated with your accounts. this could be any directory and sub structure its just a place holder

you can generate the passwords using the scripts provided its all local so no need to worry about big companies giving out your information or a data breach compromising all of your data keep your passwords in separate places and use separate keys if you can! also if possible move your private keys to offline mediums like drives to further protect your data. in the upcoming future post quantum encryption will be all we have to combat the encroachment on your right to privacy!

written in c without internet reliance
```
./simple_password_generator.bin [length] [charset]
```

its simple but effective files are shredded and the names zeroed out before deletion of the unencrypted media to assist you in preventing forensic analysis of unencrypted passwords

prerequisites include:
- gcc
- age

if you need to generate another private key with age
```
age -pq -o key.txt
```

if you need to generate a public key with age
```
age -y private-key.txt > public.txt && chmod 600 public.txt
```

the encryption and decryption is covered by the provided shell scripts they also include additional functionality for you ease of use
