from django.urls import path
from .api_views import today_shift, full_roster, request_swap

urlpatterns = [
    path('shift/today/', today_shift),
    path('roster/full/', full_roster),
    path('swap/request/', request_swap),
]
