from django.urls import path
from .views import generate_today_roster, view_roster

urlpatterns = [
    path('generate/', generate_today_roster, name='generate_roster'),
    path('view/', view_roster, name='view_roster'),
]

