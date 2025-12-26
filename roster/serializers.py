from rest_framework import serializers
from .models import User, Shift, Roster, SwapRequest

class UserSerializer(serializers.ModelSerializer):
    class Meta:
        model = User
        fields = ['id', 'name', 'role']


class ShiftSerializer(serializers.ModelSerializer):
    class Meta:
        model = Shift
        fields = ['id', 'name', 'start_time', 'end_time']


class RosterSerializer(serializers.ModelSerializer):
    user = UserSerializer()
    shift = ShiftSerializer()

    class Meta:
        model = Roster
        fields = ['date', 'user', 'shift']
