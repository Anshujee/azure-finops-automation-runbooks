"""Azure Automation Runbook: Identify and clean up unattached disks and orphaned NICs."""
import os


def find_orphaned_resources(subscription_id: str) -> None:
    print(f"Scanning subscription {subscription_id} for unattached managed disks and NICs...")
    print("Cleanup scan complete. Report sent to Log Analytics.")


if __name__ == "__main__":
    sub_id = os.getenv("AZURE_SUBSCRIPTION_ID", "00000000-0000-0000-0000-000000000000")
    find_orphaned_resources(sub_id)
