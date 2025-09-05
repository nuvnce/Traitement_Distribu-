db = connect('mongodb://localhost:27017/?directConnection=true');
db = db.getSiblingDB('company');
db.projects.drop();
db.projects.insertMany([
  { _id: 1, name: "P1", dept: "DSI", budget: 120000, city: "Lome" },
  { _id: 2, name: "P2", dept: "R&D", budget: 80000,  city: "Kara" },
  { _id: 3, name: "P3", dept: "Ops", budget: 150000,  city: "Sokode" },
  { _id: 4, name: "P4", dept: "DSI", budget: 40000,   city: "Lome" }
]);
