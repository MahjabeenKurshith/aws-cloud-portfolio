Day 1 Networking Notes
Beginner Cloud Engineering Roadmap · Networking Fundamentals

These notes cover the networking topics we learned today, from IP addresses to DNS, TCP/UDP, ports, HTTP, HTTPS, and TLS.
1. What is a computer network?
A computer network is a group of connected devices that communicate and share information.

Example:
- Your laptop connects to a network.
- It sends a request to a server.
- The server receives the request and sends a response.
- Your browser displays the result.
Why networking matters in Cloud Engineering
A cloud application can be running correctly but still be unreachable because of:
- Incorrect IP address
- DNS problems
- Firewall restrictions
- Wrong port
- Incorrect routing
- Application not listening on the expected port
A Cloud Engineer must understand how to troubleshoot these issues.

2. What is an IP address?
An IP address is a logical address used to identify a device or network interface on an IP network.

Example:
Computer                     Server
192.168.1.10  ───────────►  203.0.113.20


The computer uses the server's IP address to send network traffic.

There are two major IP versions:
- IPv4
- IPv6
We started with IPv4.
3. IPv4 address structure
An IPv4 address contains 32 bits. It is written as four decimal numbers separated by dots.

Example:
192.168.1.10


Each number is called an octet and represents 8 bits.
\[
2^8 = 256
\]

So, each octet can represent values from 0 to 255.

Examples:
192.168.1.10
10.0.0.5
172.16.2.20
8.8.8.8



4. Public IP vs Private IP
Public IP address
A public IP address is used for communication over the public internet, when routing and firewall rules allow it.

Example:
8.8.8.8


Private IP address
A private IP address is used inside private networks. It is not directly routable over the public internet.

The private IPv4 ranges are:
Range	Address range
10.0.0.0/8	10.0.0.0 – 10.255.255.255
172.16.0.0/12	172.16.0.0 – 172.31.255.255
192.168.0.0/16	192.168.0.0 – 192.168.255.255

Examples:
10.0.0.5       Private
172.16.2.20    Private
192.168.1.10   Private
8.8.8.8        Public


AWS example
An EC2 instance may have:
Private IP: 10.0.1.25
Public IP:  54.123.45.67


- Private IP: used for communication within its private network, such as a VPC.
- Public IP: may allow internet communication if routing and security rules permit it.
A server can have a private IP without a public IP. This is common for backend servers and databases.

5. What is DNS?
DNS stands for Domain Name System.

DNS helps translate domain names into IP addresses.

Example:
www.example.com → IP address


People remember domain names more easily than IP addresses. DNS helps computers find the address associated with a name.
DNS analogy
Think of DNS like your phone's contacts:
- You remember a person's name.
- Your phone stores their number.
- You select the name, and the phone uses the number.
Similarly, you enter a domain name, and DNS helps find the IP address.
What happens when you visit a website?
Enter www.example.comComputer checks DNS cacheDNS resolver finds IP addressComputer connects to serverServer sends website dataBrowser displays website




Common DNS records
Record	Purpose
A	Maps a domain to an IPv4 address
AAAA	Maps a domain to an IPv6 address
CNAME	Alias pointing to another domain name
MX	Mail server record
TXT	Text information, often used for verification

Remember:
- A record → IPv4
- AAAA record → IPv6
DNS lookup command
nslookup example.com


This helps check whether a domain name resolves to an IP address.

6. TCP and UDP
TCP
TCP stands for Transmission Control Protocol.

TCP is designed for reliable communication. It provides ordered delivery and retransmits data when needed.

Common uses:
- Websites
- SSH
- File transfers
- Database connections
UDP
UDP stands for User Datagram Protocol.

UDP is simpler and does not guarantee delivery or order. It has less communication overhead.

Common uses:
- Real-time voice/video
- Online gaming
- DNS queries (often)
- Some streaming applications
TCP vs UDP
Feature	TCP	UDP
Connection	Connection-oriented	Connectionless
Delivery guarantee	Reliable delivery	No guarantee
Data order	Maintains order	No order guarantee
Overhead	Higher	Lower
Typical use	Web, SSH, file transfer	Real-time media, DNS

Neither protocol is universally better. The choice depends on the application's needs.

7. What is a port?
An IP address identifies a network destination. A port identifies the application or service receiving traffic on that device.

Think of it like an apartment building:
- IP address = building address
- Port = apartment number
- Service = person inside the apartment
Example:
Server IP: 10.0.1.25
Port:      22
Service:   SSH


Common ports
Port	Protocol	Service	Purpose
22	TCP	SSH	Remote Linux access
80	TCP	HTTP	Website traffic
443	TCP	HTTPS	Secure website traffic
53	UDP/TCP	DNS	Domain name resolution
25	TCP	SMTP	Email transfer
3306	TCP	MySQL	Database connections
5432	TCP	PostgreSQL	Database connections
3389	TCP	RDP	Remote Windows access

AWS Security Group example
A web server may allow:
- TCP port 80 for HTTP
- TCP port 443 for HTTPS
- TCP port 22 for SSH, restricted to a trusted IP address
Opening a port to 0.0.0.0/0 allows traffic from any IPv4 address. Avoid exposing SSH or databases broadly.

8. HTTP and HTTPS
HTTP
HTTP stands for Hypertext Transfer Protocol.

It is used by browsers and web servers to exchange information.
Browser ── HTTP Request ──► Web Server
Browser ◄─ HTTP Response ── Web Server


HTTP normally uses port 80.

Example:
http://example.com


HTTP by itself does not provide TLS encryption.
HTTPS
HTTPS = HTTP + TLS protection.

HTTPS protects communication between a browser and a website.

Example:
https://example.com


HTTPS normally uses port 443.
Feature	HTTP	HTTPS
TLS encryption	No	Yes
Default port	80	443
Security	Not encrypted by TLS	Protected using TLS


9. What is TLS?
TLS stands for Transport Layer Security.

TLS helps protect data while it travels between a client and a server.

It provides:
- Encryption: Helps prevent others from reading transmitted data.
- Authentication: Certificates help verify the server's identity.
- Integrity: Helps detect whether data was changed in transit.
Simplified HTTPS process:
Browser connects to websiteServer presents TLS certificateBrowser validates certificateTLS connection is establishedEncrypted HTTPcommunication


10. HTTP response status codes
Code	Meaning
200	OK – request succeeded
301	Redirect
400	Bad Request
401	Unauthorized
403	Forbidden
404	Not Found
500	Internal Server Error
502	Bad Gateway
503	Service Unavailable

These status codes help cloud engineers identify whether a problem is related to the request, permissions, application, or server.

11. Networking commands practiced
nslookup
Checks DNS resolution:
nslookup example.com


ss
Displays network sockets:
ss -tuln


Options:
- -t = TCP
- -u = UDP
- -l = listening
- -n = numeric addresses and ports
curl
Checks a website response:
curl -I https://example.com


-I requests response headers only.

Example response:
HTTP/2 200


This means the HTTP request succeeded.

12. Day 1 Networking coverage
Covered today
- [x] What a computer network is
- [x] IP addresses
- [x] IPv4 structure: 32 bits and four octets
- [x] Public IP vs private IP
- [x] Private IPv4 ranges
- [x] DNS and domain resolution
- [x] DNS records: A, AAAA, CNAME, MX, TXT
- [x] TCP vs UDP
- [x] Common ports
- [x] HTTP vs HTTPS
- [x] TLS and encryption basics
- [x] Common HTTP status codes
- [x] Introductory commands: nslookup, ss, curl
