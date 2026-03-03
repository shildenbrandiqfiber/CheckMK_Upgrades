#!/bin/bash




ansible -vvv checkmk -i hosts -m command -u root --args "whoami"
