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
#chatgpt-mermaid-_r_5io_{font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";font-size:16px;fill:rgb(237, 237, 237);}@keyframes edge-animation-frame{from{stroke-dashoffset:0;}}@keyframes dash{to{stroke-dashoffset:0;}}#chatgpt-mermaid-_r_5io_ .edge-animation-slow{stroke-dasharray:9,5!important;stroke-dashoffset:900;animation:dash 50s linear infinite;stroke-linecap:round;}#chatgpt-mermaid-_r_5io_ .edge-animation-fast{stroke-dasharray:9,5!important;stroke-dashoffset:900;animation:dash 20s linear infinite;stroke-linecap:round;}#chatgpt-mermaid-_r_5io_ .error-icon{fill:rgb(48, 48, 48);}#chatgpt-mermaid-_r_5io_ .error-text{fill:rgb(237, 237, 237);stroke:rgb(237, 237, 237);}#chatgpt-mermaid-_r_5io_ .edge-thickness-normal{stroke-width:1px;}#chatgpt-mermaid-_r_5io_ .edge-thickness-thick{stroke-width:3.5px;}#chatgpt-mermaid-_r_5io_ .edge-pattern-solid{stroke-dasharray:0;}#chatgpt-mermaid-_r_5io_ .edge-thickness-invisible{stroke-width:0;fill:none;}#chatgpt-mermaid-_r_5io_ .edge-pattern-dashed{stroke-dasharray:3;}#chatgpt-mermaid-_r_5io_ .edge-pattern-dotted{stroke-dasharray:2;}#chatgpt-mermaid-_r_5io_ .marker{fill:rgb(175, 175, 175);stroke:rgb(175, 175, 175);}#chatgpt-mermaid-_r_5io_ .marker.cross{stroke:rgb(175, 175, 175);}#chatgpt-mermaid-_r_5io_ svg{font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";font-size:16px;}#chatgpt-mermaid-_r_5io_ p{margin:0;}#chatgpt-mermaid-_r_5io_ .label{font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";color:rgb(237, 237, 237);}#chatgpt-mermaid-_r_5io_ .cluster-label text{fill:rgb(237, 237, 237);}#chatgpt-mermaid-_r_5io_ .cluster-label span{color:rgb(237, 237, 237);}#chatgpt-mermaid-_r_5io_ .cluster-label span p{background-color:transparent;}#chatgpt-mermaid-_r_5io_ .label text,#chatgpt-mermaid-_r_5io_ span{fill:rgb(237, 237, 237);color:rgb(237, 237, 237);}#chatgpt-mermaid-_r_5io_ .node rect,#chatgpt-mermaid-_r_5io_ .node circle,#chatgpt-mermaid-_r_5io_ .node ellipse,#chatgpt-mermaid-_r_5io_ .node polygon,#chatgpt-mermaid-_r_5io_ .node path{fill:rgb(9, 23, 44);stroke:rgb(31, 78, 148);stroke-width:1px;}#chatgpt-mermaid-_r_5io_ .rough-node .label text,#chatgpt-mermaid-_r_5io_ .node .label text,#chatgpt-mermaid-_r_5io_ .image-shape .label,#chatgpt-mermaid-_r_5io_ .icon-shape .label{text-anchor:middle;}#chatgpt-mermaid-_r_5io_ .node .katex path{fill:#000;stroke:#000;stroke-width:1px;}#chatgpt-mermaid-_r_5io_ .rough-node .label,#chatgpt-mermaid-_r_5io_ .node .label,#chatgpt-mermaid-_r_5io_ .image-shape .label,#chatgpt-mermaid-_r_5io_ .icon-shape .label{text-align:center;}#chatgpt-mermaid-_r_5io_ .node.clickable{cursor:pointer;}#chatgpt-mermaid-_r_5io_ .root .anchor path{fill:rgb(175, 175, 175)!important;stroke-width:0;stroke:rgb(175, 175, 175);}#chatgpt-mermaid-_r_5io_ .arrowheadPath{fill:rgb(175, 175, 175);}#chatgpt-mermaid-_r_5io_ .edgePath .path{stroke:rgb(175, 175, 175);stroke-width:1px;}#chatgpt-mermaid-_r_5io_ .flowchart-link{stroke:rgb(175, 175, 175);fill:none;}#chatgpt-mermaid-_r_5io_ .edgeLabel{background-color:rgb(0, 0, 0);text-align:center;}#chatgpt-mermaid-_r_5io_ .edgeLabel p{background-color:rgb(0, 0, 0);}#chatgpt-mermaid-_r_5io_ .edgeLabel rect{opacity:0.5;background-color:rgb(0, 0, 0);fill:rgb(0, 0, 0);}#chatgpt-mermaid-_r_5io_ .labelBkg{background-color:rgba(0, 0, 0, 0.5);}#chatgpt-mermaid-_r_5io_ .cluster rect{fill:rgb(48, 48, 48);stroke:rgba(255, 255, 255, 0.15);stroke-width:1px;}#chatgpt-mermaid-_r_5io_ .cluster text{fill:rgb(237, 237, 237);}#chatgpt-mermaid-_r_5io_ .cluster span{color:rgb(237, 237, 237);}#chatgpt-mermaid-_r_5io_ div.mermaidTooltip{position:absolute;text-align:center;max-width:200px;padding:2px;font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";font-size:12px;background:rgb(48, 48, 48);border:1px solid rgba(255, 255, 255, 0.15);border-radius:2px;pointer-events:none;z-index:100;}#chatgpt-mermaid-_r_5io_ .flowchartTitleText{text-anchor:middle;font-size:18px;fill:rgb(237, 237, 237);}#chatgpt-mermaid-_r_5io_ rect.text{fill:none;stroke-width:0;}#chatgpt-mermaid-_r_5io_ .icon-shape,#chatgpt-mermaid-_r_5io_ .image-shape{background-color:rgb(0, 0, 0);text-align:center;}#chatgpt-mermaid-_r_5io_ .icon-shape p,#chatgpt-mermaid-_r_5io_ .image-shape p{background-color:rgb(0, 0, 0);padding:2px;}#chatgpt-mermaid-_r_5io_ .icon-shape .label rect,#chatgpt-mermaid-_r_5io_ .image-shape .label rect{opacity:0.5;background-color:rgb(0, 0, 0);fill:rgb(0, 0, 0);}#chatgpt-mermaid-_r_5io_ .label-icon{display:inline-block;height:1em;overflow:visible;vertical-align:-0.125em;}#chatgpt-mermaid-_r_5io_ .node .label-icon path{fill:currentColor;stroke:revert;stroke-width:revert;}#chatgpt-mermaid-_r_5io_ .node .neo-node{stroke:rgb(31, 78, 148);}#chatgpt-mermaid-_r_5io_ [data-look="neo"].node rect,#chatgpt-mermaid-_r_5io_ [data-look="neo"].cluster rect,#chatgpt-mermaid-_r_5io_ [data-look="neo"].node polygon{stroke:url(#chatgpt-mermaid-_r_5io_-gradient);filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-_r_5io_ [data-look="neo"].swimlane.cluster rect{filter:none;}#chatgpt-mermaid-_r_5io_ [data-look="neo"].node path{stroke:url(#chatgpt-mermaid-_r_5io_-gradient);stroke-width:1px;}#chatgpt-mermaid-_r_5io_ [data-look="neo"].node .outer-path{filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-_r_5io_ [data-look="neo"].node .neo-line path{stroke:rgb(31, 78, 148);filter:none;}#chatgpt-mermaid-_r_5io_ [data-look="neo"].node circle{stroke:url(#chatgpt-mermaid-_r_5io_-gradient);filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-_r_5io_ [data-look="neo"].node circle .state-start{fill:#000000;}#chatgpt-mermaid-_r_5io_ [data-look="neo"].icon-shape .icon{fill:url(#chatgpt-mermaid-_r_5io_-gradient);filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-_r_5io_ [data-look="neo"].icon-shape .icon-neo path{stroke:url(#chatgpt-mermaid-_r_5io_-gradient);filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-_r_5io_ .node text{font-size:14px;font-weight:600;letter-spacing:normal;fill:rgb(153, 206, 255);}#chatgpt-mermaid-_r_5io_ .edgeLabels text{font-size:13px;font-weight:600;letter-spacing:-0.08px;fill:rgb(153, 206, 255);}#chatgpt-mermaid-_r_5io_ .node tspan[font-weight="normal"],#chatgpt-mermaid-_r_5io_ .edgeLabels tspan[font-weight="normal"]{font-weight:600;}#chatgpt-mermaid-_r_5io_ .edgeLabel .label rect{opacity:1;rx:13px;ry:13px;fill:rgb(0, 14, 26);stroke:rgb(26, 62, 95);stroke-width:1px;}#chatgpt-mermaid-_r_5io_ .node rect,#chatgpt-mermaid-_r_5io_ .node circle,#chatgpt-mermaid-_r_5io_ .node ellipse,#chatgpt-mermaid-_r_5io_ .node polygon,#chatgpt-mermaid-_r_5io_ .node path{fill:rgb(0, 40, 77);stroke:rgba(255, 255, 255, 0.1);stroke-width:1px;}#chatgpt-mermaid-_r_5io_ .node rect{rx:16px;ry:16px;}#chatgpt-mermaid-_r_5io_ .mermaid-decision .label-container{fill:rgb(0, 14, 26);stroke:rgb(26, 62, 95);stroke-dasharray:2,2;}#chatgpt-mermaid-_r_5io_ .edgePaths .flowchart-link{stroke:rgb(175, 175, 175);stroke-width:1px;stroke-linecap:round;stroke-linejoin:round;}#chatgpt-mermaid-_r_5io_ .marker{fill:rgb(175, 175, 175);stroke:rgb(175, 175, 175);}#chatgpt-mermaid-_r_5io_ :root{--mermaid-font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";}Enter www.example.comComputer checks DNS cacheDNS resolver finds IP addressComputer connects to serverServer sends website dataBrowser displays website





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
#chatgpt-mermaid-_r_5jp_{font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";font-size:16px;fill:rgb(237, 237, 237);}@keyframes edge-animation-frame{from{stroke-dashoffset:0;}}@keyframes dash{to{stroke-dashoffset:0;}}#chatgpt-mermaid-_r_5jp_ .edge-animation-slow{stroke-dasharray:9,5!important;stroke-dashoffset:900;animation:dash 50s linear infinite;stroke-linecap:round;}#chatgpt-mermaid-_r_5jp_ .edge-animation-fast{stroke-dasharray:9,5!important;stroke-dashoffset:900;animation:dash 20s linear infinite;stroke-linecap:round;}#chatgpt-mermaid-_r_5jp_ .error-icon{fill:rgb(48, 48, 48);}#chatgpt-mermaid-_r_5jp_ .error-text{fill:rgb(237, 237, 237);stroke:rgb(237, 237, 237);}#chatgpt-mermaid-_r_5jp_ .edge-thickness-normal{stroke-width:1px;}#chatgpt-mermaid-_r_5jp_ .edge-thickness-thick{stroke-width:3.5px;}#chatgpt-mermaid-_r_5jp_ .edge-pattern-solid{stroke-dasharray:0;}#chatgpt-mermaid-_r_5jp_ .edge-thickness-invisible{stroke-width:0;fill:none;}#chatgpt-mermaid-_r_5jp_ .edge-pattern-dashed{stroke-dasharray:3;}#chatgpt-mermaid-_r_5jp_ .edge-pattern-dotted{stroke-dasharray:2;}#chatgpt-mermaid-_r_5jp_ .marker{fill:rgb(175, 175, 175);stroke:rgb(175, 175, 175);}#chatgpt-mermaid-_r_5jp_ .marker.cross{stroke:rgb(175, 175, 175);}#chatgpt-mermaid-_r_5jp_ svg{font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";font-size:16px;}#chatgpt-mermaid-_r_5jp_ p{margin:0;}#chatgpt-mermaid-_r_5jp_ .label{font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";color:rgb(237, 237, 237);}#chatgpt-mermaid-_r_5jp_ .cluster-label text{fill:rgb(237, 237, 237);}#chatgpt-mermaid-_r_5jp_ .cluster-label span{color:rgb(237, 237, 237);}#chatgpt-mermaid-_r_5jp_ .cluster-label span p{background-color:transparent;}#chatgpt-mermaid-_r_5jp_ .label text,#chatgpt-mermaid-_r_5jp_ span{fill:rgb(237, 237, 237);color:rgb(237, 237, 237);}#chatgpt-mermaid-_r_5jp_ .node rect,#chatgpt-mermaid-_r_5jp_ .node circle,#chatgpt-mermaid-_r_5jp_ .node ellipse,#chatgpt-mermaid-_r_5jp_ .node polygon,#chatgpt-mermaid-_r_5jp_ .node path{fill:rgb(9, 23, 44);stroke:rgb(31, 78, 148);stroke-width:1px;}#chatgpt-mermaid-_r_5jp_ .rough-node .label text,#chatgpt-mermaid-_r_5jp_ .node .label text,#chatgpt-mermaid-_r_5jp_ .image-shape .label,#chatgpt-mermaid-_r_5jp_ .icon-shape .label{text-anchor:middle;}#chatgpt-mermaid-_r_5jp_ .node .katex path{fill:#000;stroke:#000;stroke-width:1px;}#chatgpt-mermaid-_r_5jp_ .rough-node .label,#chatgpt-mermaid-_r_5jp_ .node .label,#chatgpt-mermaid-_r_5jp_ .image-shape .label,#chatgpt-mermaid-_r_5jp_ .icon-shape .label{text-align:center;}#chatgpt-mermaid-_r_5jp_ .node.clickable{cursor:pointer;}#chatgpt-mermaid-_r_5jp_ .root .anchor path{fill:rgb(175, 175, 175)!important;stroke-width:0;stroke:rgb(175, 175, 175);}#chatgpt-mermaid-_r_5jp_ .arrowheadPath{fill:rgb(175, 175, 175);}#chatgpt-mermaid-_r_5jp_ .edgePath .path{stroke:rgb(175, 175, 175);stroke-width:1px;}#chatgpt-mermaid-_r_5jp_ .flowchart-link{stroke:rgb(175, 175, 175);fill:none;}#chatgpt-mermaid-_r_5jp_ .edgeLabel{background-color:rgb(0, 0, 0);text-align:center;}#chatgpt-mermaid-_r_5jp_ .edgeLabel p{background-color:rgb(0, 0, 0);}#chatgpt-mermaid-_r_5jp_ .edgeLabel rect{opacity:0.5;background-color:rgb(0, 0, 0);fill:rgb(0, 0, 0);}#chatgpt-mermaid-_r_5jp_ .labelBkg{background-color:rgba(0, 0, 0, 0.5);}#chatgpt-mermaid-_r_5jp_ .cluster rect{fill:rgb(48, 48, 48);stroke:rgba(255, 255, 255, 0.15);stroke-width:1px;}#chatgpt-mermaid-_r_5jp_ .cluster text{fill:rgb(237, 237, 237);}#chatgpt-mermaid-_r_5jp_ .cluster span{color:rgb(237, 237, 237);}#chatgpt-mermaid-_r_5jp_ div.mermaidTooltip{position:absolute;text-align:center;max-width:200px;padding:2px;font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";font-size:12px;background:rgb(48, 48, 48);border:1px solid rgba(255, 255, 255, 0.15);border-radius:2px;pointer-events:none;z-index:100;}#chatgpt-mermaid-_r_5jp_ .flowchartTitleText{text-anchor:middle;font-size:18px;fill:rgb(237, 237, 237);}#chatgpt-mermaid-_r_5jp_ rect.text{fill:none;stroke-width:0;}#chatgpt-mermaid-_r_5jp_ .icon-shape,#chatgpt-mermaid-_r_5jp_ .image-shape{background-color:rgb(0, 0, 0);text-align:center;}#chatgpt-mermaid-_r_5jp_ .icon-shape p,#chatgpt-mermaid-_r_5jp_ .image-shape p{background-color:rgb(0, 0, 0);padding:2px;}#chatgpt-mermaid-_r_5jp_ .icon-shape .label rect,#chatgpt-mermaid-_r_5jp_ .image-shape .label rect{opacity:0.5;background-color:rgb(0, 0, 0);fill:rgb(0, 0, 0);}#chatgpt-mermaid-_r_5jp_ .label-icon{display:inline-block;height:1em;overflow:visible;vertical-align:-0.125em;}#chatgpt-mermaid-_r_5jp_ .node .label-icon path{fill:currentColor;stroke:revert;stroke-width:revert;}#chatgpt-mermaid-_r_5jp_ .node .neo-node{stroke:rgb(31, 78, 148);}#chatgpt-mermaid-_r_5jp_ [data-look="neo"].node rect,#chatgpt-mermaid-_r_5jp_ [data-look="neo"].cluster rect,#chatgpt-mermaid-_r_5jp_ [data-look="neo"].node polygon{stroke:url(#chatgpt-mermaid-_r_5jp_-gradient);filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-_r_5jp_ [data-look="neo"].swimlane.cluster rect{filter:none;}#chatgpt-mermaid-_r_5jp_ [data-look="neo"].node path{stroke:url(#chatgpt-mermaid-_r_5jp_-gradient);stroke-width:1px;}#chatgpt-mermaid-_r_5jp_ [data-look="neo"].node .outer-path{filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-_r_5jp_ [data-look="neo"].node .neo-line path{stroke:rgb(31, 78, 148);filter:none;}#chatgpt-mermaid-_r_5jp_ [data-look="neo"].node circle{stroke:url(#chatgpt-mermaid-_r_5jp_-gradient);filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-_r_5jp_ [data-look="neo"].node circle .state-start{fill:#000000;}#chatgpt-mermaid-_r_5jp_ [data-look="neo"].icon-shape .icon{fill:url(#chatgpt-mermaid-_r_5jp_-gradient);filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-_r_5jp_ [data-look="neo"].icon-shape .icon-neo path{stroke:url(#chatgpt-mermaid-_r_5jp_-gradient);filter:drop-shadow( 1px 2px 2px rgba(185,185,185,1));}#chatgpt-mermaid-_r_5jp_ .node text{font-size:14px;font-weight:600;letter-spacing:normal;fill:rgb(153, 206, 255);}#chatgpt-mermaid-_r_5jp_ .edgeLabels text{font-size:13px;font-weight:600;letter-spacing:-0.08px;fill:rgb(153, 206, 255);}#chatgpt-mermaid-_r_5jp_ .node tspan[font-weight="normal"],#chatgpt-mermaid-_r_5jp_ .edgeLabels tspan[font-weight="normal"]{font-weight:600;}#chatgpt-mermaid-_r_5jp_ .edgeLabel .label rect{opacity:1;rx:13px;ry:13px;fill:rgb(0, 14, 26);stroke:rgb(26, 62, 95);stroke-width:1px;}#chatgpt-mermaid-_r_5jp_ .node rect,#chatgpt-mermaid-_r_5jp_ .node circle,#chatgpt-mermaid-_r_5jp_ .node ellipse,#chatgpt-mermaid-_r_5jp_ .node polygon,#chatgpt-mermaid-_r_5jp_ .node path{fill:rgb(0, 40, 77);stroke:rgba(255, 255, 255, 0.1);stroke-width:1px;}#chatgpt-mermaid-_r_5jp_ .node rect{rx:16px;ry:16px;}#chatgpt-mermaid-_r_5jp_ .mermaid-decision .label-container{fill:rgb(0, 14, 26);stroke:rgb(26, 62, 95);stroke-dasharray:2,2;}#chatgpt-mermaid-_r_5jp_ .edgePaths .flowchart-link{stroke:rgb(175, 175, 175);stroke-width:1px;stroke-linecap:round;stroke-linejoin:round;}#chatgpt-mermaid-_r_5jp_ .marker{fill:rgb(175, 175, 175);stroke:rgb(175, 175, 175);}#chatgpt-mermaid-_r_5jp_ :root{--mermaid-font-family:-apple-system-body,ui-sans-serif,-apple-system,system-ui,"Segoe UI",Helvetica,"Apple Color Emoji",Arial,sans-serif,"Segoe UI Emoji","Segoe UI Symbol";}Browser connects to websiteServer presents TLS certificateBrowser validates certificateTLS connection is establishedEncrypted HTTPcommunication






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
