from fastapi import FastAPI
from pydantic import BaseModel, Field
from math import radians,sin,cos,asin,sqrt
app=FastAPI(title='PropertySphere Analytics')
class Metrics(BaseModel):
    units:int=Field(ge=0)
    occupied:int=Field(ge=0)
    revenue:int=Field(ge=0)
    arrears:int=Field(ge=0)
    cost:int=Field(ge=0)
@app.get('/health')
def health(): return {'status':'ok'}
@app.post('/metrics')
def metrics(m:Metrics):
    return {**m.model_dump(),'occupancy':round(100*m.occupied/max(1,m.units),2),'net_collections':m.revenue-m.cost}
@app.get('/distance')
def distance(lat:float,lon:float,target_lat:float,target_lon:float):
    a,b,c,d=map(radians,[lat,lon,target_lat,target_lon]); h=sin((c-a)/2)**2+cos(a)*cos(c)*sin((d-b)/2)**2
    return {'km':round(6371*2*asin(sqrt(min(1,max(0,h)))),2)}
