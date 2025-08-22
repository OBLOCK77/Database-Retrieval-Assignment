// MongoDB Real Estate Database with Property Offers
use('realestate_mongo');

db.createCollection("Users", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["name","email","role"],
      properties: {
        name: { bsonType: "string" },
        email: { bsonType: "string" },
        role: { enum: ["BUYER","SELLER","AGENT"] }
      }
    }
  }
});

db.createCollection("Properties", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["title","price","location","listed_by"],
      properties: {
        title: { bsonType: "string" },
        price: { bsonType: "double" },
        location: { bsonType: "string" },
        listed_by: { bsonType: "objectId" }
      }
    }
  }
});

// New: Offers made by buyers on properties
db.createCollection("Offers", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["property_id","buyer_id","offer_amount","status"],
      properties: {
        property_id: { bsonType: "objectId" },
        buyer_id: { bsonType: "objectId" },
        offer_amount: { bsonType: "double" },
        status: { enum: ["PENDING","ACCEPTED","REJECTED"] },
        date: { bsonType: "date" }
      }
    }
  }
});
