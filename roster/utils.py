from .models import User, Shift, Roster

def generate_roster(roster_date):
    if Roster.objects.filter(date=roster_date).exists():
        return "Roster already generated"

    users = list(User.objects.order_by('priority'))
    shifts = list(Shift.objects.all())

    if not shifts:
        return "No shifts configured"

    if not users:
        return "No users configured"

    shift_count = len(shifts)

    # Rotate users daily (fairness)
    rotation = roster_date.day % len(users)
    rotated_users = users[rotation:] + users[:rotation]

    # Assign only required number of users to shifts
    assigned_users = rotated_users[:shift_count]

    for user, shift in zip(assigned_users, shifts):
        Roster.objects.create(
            user=user,
            shift=shift,
            date=roster_date
        )

    return f"Roster generated successfully for {shift_count} shifts"

