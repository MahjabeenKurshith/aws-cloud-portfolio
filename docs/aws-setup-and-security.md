# AWS Setup and Security

## EC2 checklist

- [ ] Select a Region close to the intended users or workload.
- [ ] Launch Ubuntu 22.04/24.04 LTS.
- [ ] Use a small suitable instance size for a learning lab.
- [ ] Apply a meaningful Name tag.
- [ ] Use an appropriate key pair or EC2 Instance Connect.
- [ ] Attach a dedicated Security Group.
- [ ] Review storage size and encryption settings.
- [ ] Confirm budget alerts and understand current pricing.

## Security Group guidance

| Direction | Protocol | Port | Recommended source/destination |
|---|---|---:|---|
| Inbound | TCP | 22 | Your public IP `/32`; additionally, the regional EC2 Instance Connect managed prefix list if using browser-based connection |
| Outbound | As required | As required | Restrict according to workload; default allow-all is convenient for a disposable learning lab but not a universal production recommendation |

Do not add inbound "All traffic from 0.0.0.0/0". For browser-based EC2 Instance Connect, the managed prefix list is Region-specific. Confirm the correct prefix list for the instance's Region.

## Access practices

- Use key-based authentication where possible.
- Keep private keys outside Git repositories.
- Use separate accounts for separate people or automation.
- Grant sudo only when there is a real administrative requirement.
- Review access and remove unused accounts.
- Patch the operating system regularly.

## Cost hygiene

- Check current AWS pricing and account-specific Free Tier / credit terms before launching.
- A stopped EC2 instance can still incur EBS storage charges.
- Public IPv4 addresses, snapshots, data transfer, and other resources may have separate charges.
- Terminate disposable instances when the lab is finished and no longer needed.
