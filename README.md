# Error-Handling-in-Shell-Scripting
Error handling in shell scripting ensures scripts run reliably and manage unexpected issues like missing files, invalid inputs, or permission errors. By using exit codes, conditional checks, traps, and clear error messages, this project explores practical techniques to build robust, maintainable, and user-friendly scripts.


## Implementing Error Handling

When implementing error handling in shell scripting, it is important to adopt structured strategies to ensure that errors are detected, managed, and communicated effectively. Proper error handling not only improves the reliability of a script but also makes it easier for users to understand and resolve issues when they arise. Below are some key steps to follow:

- Identify Potential Errors: Proceed by anticipating areas in your script where errors are most likely to occur. These may include invalid inputs, missing files, permission denials, or command execution failures. By identifying these risks in advance, you can design appropriate safeguards to minimise their impact on script execution.

- Use Conditional Statements: Incorporate conditional structures such as if, elif, and else to check for specific error conditions and handle them accordingly. Additionally, monitor the exit status of commands using the special variable $?. A value of 0 indicates that the command executed successfully, while any non-zero value suggests an error. By evaluating this status, you can trigger alternate actions or error-handling routines to maintain script stability.

- Provide Informative Messages: When an error occurs, ensure that the script generates clear and descriptive feedback. These messages should specify what went wrong and, where possible, offer guidance on how the user can resolve the issue. For example, instead of displaying a generic error, a message like “Permission denied: Please run the script with elevated privileges” helps the user take corrective action more quickly.

# Examples and Steps Involved In Error Handling

Here i created an example of a Backup file named File-backup-Script by combining the techniques and the steps involed in implementing effective error handling in a real life scenario. 

![](./img/1.backup-flie.png)

## #!/bin/bash (Shebang)
- Tells the computer to run the script with the Bash shell.

## set -e
- Makes the script stop immediately if any command fails.
- Without this, the script might continue running even after an error.

## trap '...' ERR

- Defines what to do when an error happens.
- Here: it prints ❌ with the line number ($LINENO) and then exits the script.

## Variables

SOURCE_DIR="$HOME/Documents"
BACKUP_DIR="$HOME/Backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

- SOURCE_DIR → The folder you want to back up (~/Documents).
- BACKUP_DIR → Where backups will be stored (~/Backups).
- TIMESTAMP → Current date and time (like 20250913_213045).
- BACKUP_FILE → Backup file name (example: backup_20250913_213045.tar.gz).
- LOG_FILE → File where log messages are saved.

## echo "Starting backup..." | tee -a "$LOG_FILE"

- Prints a message to the screen.
- tee -a → also writes that message into the log file.

## Check if source folder exists (if [ ! -d "$SOURCE_DIR" ];)

- If the Documents folder doesn’t exist → print an error and exit.

## Check if backup folder exists (if [ ! -d "$BACKUP_DIR" ];) And mkdir -p "$BACKUP_DIR

- If the Backups folder doesn’t exist, create it. 
- mkdir -p ensures that it creates the folder safely (even if parents are missing).

## Verify  backup file (if [ -f "$BACKUP_FILE" ];)

- If the backup file exists → print success message.
- If not → print failure message and exit.

## running the script
After running the script, i got the reply.

![](./img/2.Running-the-script.png)

# Handling S3 Bucket Existe nce Error

When creating S3 buckets with a script, an error can happen if the bucket already exists. To prevent this, the script should first check whether the bucket is there before trying to create it. If it already exists, the script can simply show a message instead of failing.

Also, if you run the script multiple times without checks, you might end up with too many EC2 instances and errors with S3 bucket creation. That’s why it’s important to think ahead about possible errors during script execution and handle each one properly.

Here is a screenshot of an updated version of the S3 bucket script that includes error handling. This script saves time by automatically creating and managing S3 buckets for multiple departments, checking for duplicates, and reporting success or failure

![](./img/3.s3_buckets.png)

## Explaining the Script

## create_s3_buckets() {

- This defines a function named create_s3_buckets. A function is like a reusable block of code.

## company="datawise"

- Sets the company name as datawise, and This will be used to build unique bucket names.

## departments=("Marketing" "Sales" "HR" "Operations" "Media")

- Creates an array (list) of departments, each each department will get its own bucket.

## for department in "${departments[@]}"; do

- The for loop goes through each department in the list one by one.

## bucket_name="${company}-${department}-Data-Bucket

- Builds the bucket name using the company and department.

## if aws s3api head-bucket --bucket "$bucket_name" &>/dev/null; then
## echo "S3 bucket '$bucket_name' already exists." 

- head-bucket checks if the bucket already exists in S3.
- &>/dev/null hides the output (only keeps success/failure).
- If the bucket exists → prints a message saying it already exists.

## else ; aws s3api create-bucket --bucket "$bucket_name" --region your-region

- else runs if the bucket does not exist.
- create-bucket: actually creates the S3 bucket in the specified region.

## if [ $? -eq 0 ]; then
## echo "S3 bucket '$bucket_name' created successfully."
## else; echo "Failed to create S3 bucket '$bucket_name'."
## fi

- $? stores the exit status of the last command.
- 0 means success.
- If the bucket creation worked → print success.
- If it failed → print failure.
- Ends the if statement and the loop.
- 