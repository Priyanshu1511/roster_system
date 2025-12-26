from django.contrib import admin
from .models import User, Shift, Roster, SwapRequest

admin.site.register(User)
admin.site.register(Shift)
admin.site.register(Roster)
admin.site.register(SwapRequest)
