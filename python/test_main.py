from fastapi.testclient import TestClient
from main import app
c=TestClient(app)
def test_health(): assert c.get('/health').status_code==200
def test_metrics(): assert c.post('/metrics',json=dict(units=4,occupied=2,revenue=100,arrears=0,cost=10)).json()['occupancy']==50
def test_invalid(): assert c.post('/metrics',json=dict(units=-1,occupied=2,revenue=100,arrears=0,cost=10)).status_code==422
def test_distance(): assert c.get('/distance?lat=0&lon=0&target_lat=0&target_lon=0').json()['km']==0
