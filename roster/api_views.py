from rest_framework.decorators import api_view
from rest_framework.response import Response
from django.utils.timezone import localdate
from datetime import timedelta

from .models import Roster, SwapRequest
from .serializers import RosterSerializer


# =====================================================
# API: Get today's shift for a user
# URL: /api/shift/today/?user_id=1
# =====================================================
@api_view(['GET'])
def today_shift(request):
    user_id = request.GET.get('user_id')

    if not user_id:
        return Response({"error": "user_id is required"}, status=400)

    today = localdate()

    roster = (
        Roster.objects
        .select_related('user', 'shift')
        .filter(user_id=user_id, date=today)
        .first()
    )

    if not roster:
        return Response({"message": "No shift today"})

    serializer = RosterSerializer(roster)
    return Response(serializer.data)


# =====================================================
# API: Get FULL roster (for mobile table screen)
# URL: /api/roster/full/
# =====================================================
@api_view(['GET'])
def full_roster(request):
    rosters = (
        Roster.objects
        .select_related('user', 'shift')
        .order_by('date', 'shift__start_time')
    )

    serializer = RosterSerializer(rosters, many=True)
    return Response(serializer.data)


# =====================================================
# API: Create SWAP request (ONLY for TOMORROW)
# URL: /api/swap/request/
# =====================================================
@api_view(['POST'])
def request_swap(request):
    user_id = request.data.get('user_id')
    target_user_id = request.data.get('target_user_id')

    if not user_id or not target_user_id:
        return Response(
            {"error": "user_id and target_user_id required"},
            status=400
        )

    tomorrow = localdate() + timedelta(days=1)

    roster = Roster.objects.filter(
        user_id=user_id,
        date=tomorrow
    ).first()

    if not roster:
        return Response(
            {"error": "Swap allowed only for tomorrow's shift"},
            status=400
        )

    SwapRequest.objects.create(
        from_user_id=user_id,
        to_user_id=target_user_id,
        roster=roster
    )

    return Response({"message": "Swap request sent"})
