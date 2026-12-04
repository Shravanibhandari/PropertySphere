# API reference
Base http://localhost:13101. POST JSON, GET no body. Login returns token; protected calls use Authorization: Bearer TOKEN. See api/index.js for exact schemas. Errors use {error: string}.
- GET /health, /units?city=Pune&max=30000
- POST /login {username,password}
- POST /units {title,city,kind,rent,area,lat,lon} (owner)
- GET /applications; POST /applications {unit}; POST /applications/:id/approve {}; POST /applications/:id/lease {start,end,contract:true}
- GET /leases, /rent; POST /rent/:id/pay {}
- GET /inquiries; POST /inquiries {unit,message,visit?}
- GET /maintenance; POST /maintenance {lease,description}; POST /maintenance/:id/resolve {cost}
- GET /analytics (admin)
Python Swagger: http://localhost:13102/docs
