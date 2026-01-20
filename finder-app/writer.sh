#Acknowledgements: Lost ChatGPT chat, acknowledgements in comments below.
#!/bin/bash
 
if [ $# -lt 2 ]; then
        echo "Error: arguments not present."
	echo "Usage: $0 <filesdir><search"
        exit 1
fi
  
writefile="$1"
writestr="$2"

#Used chat gpt to write this
writedir=$(dirname "$writefile")
mkdir -p "$writedir" || {
	echo "Error could not create directory."
	exit 1
}

echo "$writestr" > "$writefile"||{
	echo "Error: could not create file."
	exit 1
}

