from datetime import date
from django.http import JsonResponse
from django.shortcuts import render

# Models & utils
from .models import Roster
from .utils import generate_roster

# DRF imports for Mobile API
from rest_framework.decorators import api_view
from rest_framework.response import Response
from .serializers import RosterSerializer


# -----------------------------
# ADMIN / WEB VIEWS
# -----------------------------

def generate_today_roster(request):
    """
    Generates roster for today (Admin trigger)
    URL: /roster/generate/
    """
    result = generate_roster(date.today())
    return JsonResponse({"message": result})


def view_roster(request):
    """
    Shows roster in HTML table format
    URL: /roster/view/
    """
    rosters = Roster.objects.select_related('user', 'shift').order_by('date')
    return render(request, 'roster/roster_table.html', {'rosters': rosters})


# -----------------------------
# MOBILE API VIEWS (JSON)
# -----------------------------

@api_view(['GET'])
def api_today_shift(request):
    """
    Mobile API: Get today's shift for a user
    URL: /api/shift/today/?user_id=1
    """
    user_id = request.GET.get('user_id')

    roster = Roster.objects.filter(
        user_id=user_id,
        date=date.today()
    ).first()

    if not roster:
        return Response({"message": "No shift today"})

    serializer = RosterSerializer(roster)
    return Response(serializer.data)


@api_view(['GET'])
def api_weekly_roster(request):
    """
    Mobile API: Get full roster (weekly/monthly)
    URL: /api/roster/weekly/
    """
    rosters = Roster.objects.all().order_by('date')
    serializer = RosterSerializer(rosters, many=True)
    return Response(serializer.data)
