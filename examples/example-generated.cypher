WITH [
  {src: "Footwork", tgt: "Service"},
  {src: "Ready Stance", tgt: "Shakehand Grip"},
  {src: "Four Basic Strokes", tgt: "Table Tennis"},
  {src: "Forehand Drive", tgt: "Spin"},
  {src: "Backhand Push", tgt: "Forehand Push"},
  {src: "Backhand Drive", tgt: "Spin"},
  {src: "Crossover Point", tgt: "Mental Strategy"}
] AS pairs
UNWIND pairs AS pair
MATCH (start:`base` {entity_id: pair.src})-[r:DIRECTED]->(end:`base` {entity_id: pair.tgt})
RETURN pair.src AS src_id, pair.tgt AS tgt_id, collect(properties(r)) AS edges
//RETURN start



//The Four Basic Strokes are fundamental techniques essential for playing table tennis effectively.