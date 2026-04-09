from datetime import datetime

def main():
    print("--- Executing Spreadsheet Logic Simulation ---")

    # 1. Setup Ticket Data
    ticket_data = [
        {"ticket_id": "isu-sjd-457", "created_at": "2021-08-19 16:45:43", "closed_at": "2021-08-22 12:33:32", "outlet_id": "wrqy-juv-978", "cms_id": "vew-iuvd-12"},
        {"ticket_id": "qer-fal-092", "created_at": "2021-08-21 11:09:22", "closed_at": "2021-08-21 17:13:45", "outlet_id": "8woh-k3u-23b", "cms_id": "cms-001"},
        {"ticket_id": "tk-003", "created_at": "2021-08-21 10:15:00", "closed_at": "2021-08-21 10:45:00", "outlet_id": "8woh-k3u-23b", "cms_id": "cms-003"} # Same hour example
    ]

    for t in ticket_data:
        t['created_at_dt'] = datetime.strptime(t['created_at'], "%Y-%m-%d %H:%M:%S")
        t['closed_at_dt'] = datetime.strptime(t['closed_at'], "%Y-%m-%d %H:%M:%S")

    # 2. Setup Feedbacks Data
    feedbacks_data = [
        {"cms_id": "vew-iuvd-12", "feedback_at": "2021-08-21 13:26:48", "feedback_rating": 3, "ticket_created_at": None},
        {"cms_id": "cms-003", "feedback_at": "2021-08-21 14:00:00", "feedback_rating": 5, "ticket_created_at": None}
    ]

    print("\n[Question 1]: Populate 'ticket_created_at' in feedbacks using cms_id as the key")
    # Simulating INDEX-MATCH or VLOOKUP
    ticket_dict = {t['cms_id']: t['created_at'] for t in ticket_data}
    
    for f in feedbacks_data:
        # Lookup the created_at matching the cms_id
        f['ticket_created_at'] = ticket_dict.get(f['cms_id'], "Not Found")
        print(f"CMS ID {f['cms_id']} -> Ticket Created At: {f['ticket_created_at']}")

    print("\n[Question 2]: Fetch outlet-wise count of tickets created AND closed in...")
    
    same_day_counts = {}
    same_hour_counts = {}

    for t in ticket_data:
        outlet = t['outlet_id']
        if outlet not in same_day_counts:
            same_day_counts[outlet] = 0
            same_hour_counts[outlet] = 0
            
        c_dt = t['created_at_dt']
        cl_dt = t['closed_at_dt']

        # 2a. The same day
        is_same_day = c_dt.date() == cl_dt.date()
        if is_same_day:
            same_day_counts[outlet] += 1
            
        # 2b. The same hour of the same day
        is_same_hour = is_same_day and (c_dt.hour == cl_dt.hour)
        if is_same_hour:
            same_hour_counts[outlet] += 1

    print("\nResult 2a (Same Day Count by Outlet):")
    for outlet, count in same_day_counts.items():
        print(f"  Outlet: {outlet} | Same Day Count: {count}")

    print("\nResult 2b (Same Hour Count by Outlet):")
    for outlet, count in same_hour_counts.items():
        print(f"  Outlet: {outlet} | Same Hour Count: {count}")
    
    print("\n--- Execution Completed Successfully ---")

if __name__ == "__main__":
    main()
