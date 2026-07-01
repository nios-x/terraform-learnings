# Why not always use `/16`?

Although `/16` gives **65,536 IP addresses**, it isn't always the best choice.

## Reasons

### 1. Most applications don't need that many IPs

Example:

- 5 EC2 instances
- 1 RDS
- 1 Redis
- 1 Load Balancer

Total ≈ **10 IP addresses**

Using a `/16` network for only 10 resources wastes a huge IP range. A `/24` (251 usable IPs in AWS) is usually more than enough.

---

### 2. Better network planning

Many companies reserve different CIDR blocks for different environments.

Example:

| Environment | CIDR |
|-------------|------|
| Production | `10.0.0.0/16` |
| Development | `10.1.0.0/16` |
| Testing | `10.2.0.0/16` |

Or for smaller projects:

| Environment | CIDR |
|-------------|------|
| Production | `10.0.1.0/24` |
| Development | `10.0.2.0/24` |
| Testing | `10.0.3.0/24` |

This keeps networks organized and leaves room for future VPCs.

---

### 3. CIDR blocks cannot overlap

Suppose one VPC already uses:

```text
10.0.0.0/16
```

This covers:

```text
10.0.0.0 → 10.0.255.255
```

Now you **cannot** create another VPC using:

```text
10.0.1.0/24
```

because it already belongs to the `/16` range.

---

### 4. Easier troubleshooting

Instead of random IPs, companies assign ranges by purpose.

```text
10.0.1.0/24  → Frontend
10.0.2.0/24  → Backend
10.0.3.0/24  → Database
```

From the IP address alone, engineers can identify where a resource belongs.

---

### 5. Connecting VPCs

When using **VPC Peering** or **Transit Gateway**, VPC CIDR blocks **must not overlap**.

Bad:

```text
VPC A : 10.0.0.0/16
VPC B : 10.0.0.0/16
```

These VPCs **cannot** communicate.

Good:

```text
VPC A : 10.0.0.0/16
VPC B : 10.1.0.0/16
```

---

# How does a Public IP work?

Every EC2 instance always gets a **private IP** from the VPC.

Example:

```text
VPC
10.0.0.0/16

EC2
Private IP: 10.0.1.15
```


```text
Private IP : 10.0.1.15
Public IP  : 54.210.20.14
```

If the instance needs Internet access, AWS assigns a public IP.
The VM still communicates using **10.0.1.15**.

AWS performs **1:1 Network Address Translation (NAT)**.

## Incoming traffic

```text
Internet
    │
54.210.20.14
    │
AWS NAT
    │
10.0.1.15
    │
EC2
```

A request sent to the public IP is translated by AWS and delivered to the instance's private IP.

---

## Outgoing traffic

When the EC2 sends traffic:

```text
EC2
10.0.1.15
    │
AWS NAT
    │
54.210.20.14
    │
Internet
```

The destination sees only the **public IP**.

---

# Summary

- `/16` = 65,536 IPs (good for large environments).
- `/24` = 256 IPs (251 usable in AWS), enough for many applications.
- Smaller CIDR blocks make networks easier to manage and avoid overlap.
- Every EC2 gets a **private IP**.
- Public IPs are mapped by AWS to private IPs using **1:1 NAT**.
- The EC2 itself always communicates using its private IP.