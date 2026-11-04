Day 1 Linux Notes
Beginner Cloud Engineering Roadmap · Linux Fundamentals

These notes cover the Linux topics we learned today, from opening the terminal to navigating directories, managing files, and searching for information. You can save them in your aws-cloud-portfolio repository later.
1. What is Linux?
Linux is an operating system used on many servers, including cloud servers such as AWS EC2.

A Cloud Engineer uses Linux to:
- Manage servers
- Create and manage files
- Install software
- Start and stop services
- Check logs
- Troubleshoot problems
- Connect to remote servers using SSH
Today, we used an online Ubuntu Linux terminal.
2. Our Linux environment
We ran:
whoami
pwd
uname -a


Command	Purpose	Our result
whoami	Shows current username	root
pwd	Shows current directory	/root initially
uname -a	Shows system/kernel information	Ubuntu Linux

Root user
root is the Linux administrator user. It has powerful permissions.

Our terminal prompt looked like this:
root@ubuntu:~$


Part	Meaning
root	Current username
ubuntu	Hostname
~	Current user's home directory
$	Command prompt

For our root user, ~ represents /root.

3. Linux filesystem structure
Linux directories are arranged like a tree, starting from /.







medium.com


Directory	Purpose
/	Top-level filesystem directory
/home	Home directories of normal users
/root	Root user's home directory
/etc	Configuration files
/var	Logs and changing data
/tmp	Temporary files
/usr	Programs and libraries
/boot	Boot-related files
/dev	Device files
/proc	Process and kernel information
/opt	Optional software
/mnt	Mount point for filesystems

Special directory symbols
Symbol	Meaning
/	Filesystem root
~	Current user's home directory
.	Current directory
..	Parent directory

Example:
cd ..


This moves one directory level up.

4. Navigating directories
pwd — Print Working Directory
Shows where you are.
pwd


Example output:
/home/cloud-lab


ls — List files and directories
ls


Useful options:
ls -l
ls -a
ls -la


Command	Purpose
ls	List visible files
ls -l	Detailed listing
ls -a	Include hidden files
ls -la	Detailed listing including hidden files

cd — Change Directory
cd /home
cd cloud-lab
cd ..
cd ~
cd -


Command	Purpose
cd /home	Go to /home
cd cloud-lab	Enter cloud-lab from the current directory
cd ..	Go to parent directory
cd ~	Go to your home directory
cd -	Return to the previous directory

Important: Absolute vs relative paths
Suppose the file is located at:
/home/cloud-lab/notes.txt


An absolute path starts from /:
cat /home/cloud-lab/notes.txt


A relative path is based on your current location:
cat notes.txt


If you are already inside /home/cloud-lab, both commands refer to the same file.

Navigation tip: If you're confused, use pwd first, then ls.

5. Creating directories and files
mkdir — Make Directory
mkdir cloud-lab


Creates a directory named cloud-lab.
touch — Create an empty file
touch notes.txt


Creates an empty file if it doesn't exist.
echo — Write text
echo "Hello Linux" > notes.txt


The > symbol writes the text into the file and replaces existing content.

To add text without replacing existing content:
echo "Another line" >> notes.txt


Symbol	Meaning
>	Replace/write file content
>>	Append to file content

cat — Display file content
cat notes.txt



6. Copying, moving, and deleting files
cp — Copy
cp notes.txt backup.txt


Creates a copy named backup.txt.
mv — Move or rename
Rename a file:
mv commands.txt linux-commands.txt


Move a file into a directory:
mv backup.txt documents/


rm — Remove
rm linux-commands.txt


⚠️ Linux's rm generally deletes files without a recycle bin. Check the path and filename before deleting anything. Avoid destructive commands such as rm -rf /.

7. Finding files with find
find searches for files and directories.

Find a specific file:
find /home/cloud-lab -name "ssh.txt"


Find all .txt files:
find /home/cloud-lab -name "*.txt"


Part	Meaning
find	Search
/home/cloud-lab	Where to search
-name	Match by filename
*.txt	Any filename ending in .txt


8. Searching text with grep
grep searches for text inside files.
grep "Linux" notes.txt


Useful options:
Command	Purpose
grep "Linux" notes.txt	Search for exact case
grep -i "linux" notes.txt	Ignore uppercase/lowercase
grep -n "Linux" notes.txt	Show line number
grep -in "linux" notes.txt	Ignore case and show line number
grep -r "Linux" documents/	Search recursively in a directory

Why your earlier grep command returned nothing
You searched for:
grep -n "linux" notes.txt


But the text was Linux with a capital L.

By default, grep is case-sensitive. Use -i to ignore case:
grep -in "linux" notes.txt



9. Viewing files
cat
Displays the whole file:
cat sample.txt


head
Displays the beginning of a file:
head sample.txt
head -n 2 sample.txt


tail
Displays the end of a file:
tail sample.txt
tail -n 2 sample.txt


less
Lets you read a file page by page:
less sample.txt


Useful keys inside less:
Key	Action
Space	Next page
b	Previous page
/word	Search
q	Quit

Cloud Engineer example
To watch a log file as new entries appear:
tail -f /var/log/syslog


Press Ctrl + C to stop.

10. Common beginner errors we learned from
Error/confusion	Explanation
File doesn't exist	You may be in the wrong directory or using the wrong path
grep doesn't show a result	Text may differ in uppercase/lowercase
Using ~/home/...	~ means /root for our root user; it doesn't mean /
Unsure where you are	Run pwd
Unsure what a folder contains	Run ls
Want to enter a folder	Use cd foldername
Want to return one level	Use cd ..

The most important habit: Know your current location before using relative paths.

11. Day 1 Linux coverage
Covered today
- [x] What Linux is and why cloud engineers use it
- [x] Root user and terminal prompt
- [x] Linux filesystem and important directories
- [x] Navigation: pwd, ls, cd
- [x] Absolute and relative paths
- [x] Creating directories and files: mkdir, touch
- [x] Writing and reading files: echo, cat
- [x] Copying, moving, and deleting: cp, mv, rm
- [x] Finding files: find
- [x] Searching text: grep
- [x] Viewing files: head, tail, less
