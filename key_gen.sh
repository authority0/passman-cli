#!/bin/bash

sudo mkdir .private
mkdir .public

sudo chown root:root .private

sudo chmod 600 .private
sudo chmod 600 .public

sudo age-keygen -pq -o .private/private.txt
sudo age-keygen -y .private/private.txt > .public/public.txt

sudo chmod 600 .public/public.txt
