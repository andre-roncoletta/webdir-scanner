# WebDir-Scanner
Bash script designed to perform directory and file enumeration on web servers using a wordlist. The tool sends HTTP requests for each entry in the wordlist and identifies existing resources, redirects, and protected pages, displaying the results in a clean, colorized terminal output.

## Features
- Directory and file enumeration using a custom wordlist.
- Sends HTTP requests with a customizable User-Agent.
- Displays execution information, including: Target URL, wordlist used, number of entries in the wordlist, User-Agent, start and end time
- Detects and displays the following HTTP status codes:
  - 200 (OK) – Resource found.
  - 301, 302, 307 and 308 – Resource redirected, displaying the destination URL.
  - 401 (Unauthorized) – Resource requires authentication.
  - 403 (Forbidden) – Access to the resource is denied.
- Generates a final summary showing the total number of responses for each monitored HTTP status code.

## Requirements
- Linux
- Bash
- cURL

## Usage

```bash
./script.sh URL WORDLIST USER-AGENT
```

### Example

```bash
./script.sh https://example.com wordlist.txt "Mozilla/5.0"
```
##  Parameters

| Parameter      | Description                                        |
| -------------- | -------------------------------------------------- |
| **URL**        | Target URL to be analyzed.                         |
| **WORDLIST**   | File containing the directories and files to test. |
| **USER-AGENT** | User-Agent string used for the HTTP requests.      |

## How It Works

1. The script validates the user-provided arguments.
2. It displays execution details, including the target URL, wordlist, and start time.
3. It iterates through every entry in the wordlist, sending an HTTP request using `curl`.
4. The returned HTTP status code is analyzed.
5. Matching results are displayed in real time using different colors for each response type.
6. When the scan is complete, the script prints a summary with the total number of detected HTTP status codes.

## Notes

* The script introduces a small random delay between requests to reduce the request rate against the target server.
* Connection and response timeouts are configured to prevent the scan from hanging on slow or unreachable hosts.
* The User-Agent can be customized to emulate different web browsers or HTTP clients.

## Author

Developed by **Andre Roncoletta**.

