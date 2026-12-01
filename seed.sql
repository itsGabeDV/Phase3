-- Movie Tracker demonstration data.
-- Run after phase2_schema.sql. This resets all four project tables.
TRUNCATE TABLE review, watchlist, media, users RESTART IDENTITY CASCADE;

-- 35 real movies followed by 15 real television shows.
INSERT INTO media (m_title, m_type, m_director, m_year, m_description) VALUES
('The Shawshank Redemption','Movie','Frank Darabont',1994,'Two imprisoned men form a lasting friendship over many years.'),
('The Godfather','Movie','Francis Ford Coppola',1972,'The aging patriarch of a crime dynasty transfers control to his son.'),
('The Dark Knight','Movie','Christopher Nolan',2008,'Batman faces a criminal mastermind who plunges Gotham into chaos.'),
('Pulp Fiction','Movie','Quentin Tarantino',1994,'Interwoven stories follow criminals in Los Angeles.'),
('The Lord of the Rings: The Fellowship of the Ring','Movie','Peter Jackson',2001,'A hobbit begins a journey to destroy a powerful ring.'),
('Forrest Gump','Movie','Robert Zemeckis',1994,'A kindhearted man witnesses decades of American history.'),
('Inception','Movie','Christopher Nolan',2010,'A thief enters dreams to plant an idea in a target mind.'),
('The Matrix','Movie','Lana and Lilly Wachowski',1999,'A hacker discovers that his world is a simulated reality.'),
('Goodfellas','Movie','Martin Scorsese',1990,'A young man rises through the ranks of organized crime.'),
('Spirited Away','Movie','Hayao Miyazaki',2001,'A girl enters a mysterious world ruled by spirits.'),
('Interstellar','Movie','Christopher Nolan',2014,'Explorers travel through a wormhole to find humanity a new home.'),
('Parasite','Movie','Bong Joon Ho',2019,'A struggling family gradually enters the life of a wealthy household.'),
('The Silence of the Lambs','Movie','Jonathan Demme',1991,'An FBI trainee seeks help from an imprisoned psychiatrist.'),
('Gladiator','Movie','Ridley Scott',2000,'A betrayed Roman general seeks justice in the arena.'),
('The Departed','Movie','Martin Scorsese',2006,'An officer and an informant infiltrate opposing sides in Boston.'),
('Whiplash','Movie','Damien Chazelle',2014,'A driven drummer studies under a demanding instructor.'),
('The Prestige','Movie','Christopher Nolan',2006,'Two stage magicians become consumed by their rivalry.'),
('Alien','Movie','Ridley Scott',1979,'A space crew encounters a deadly extraterrestrial organism.'),
('Back to the Future','Movie','Robert Zemeckis',1985,'A teenager accidentally travels thirty years into the past.'),
('The Lion King','Movie','Roger Allers and Rob Minkoff',1994,'A young lion must reclaim his place as king.'),
('Saving Private Ryan','Movie','Steven Spielberg',1998,'Soldiers search for a paratrooper after the Normandy landings.'),
('City of God','Movie','Fernando Meirelles',2002,'Young people grow up amid crime in Rio de Janeiro.'),
('The Green Mile','Movie','Frank Darabont',1999,'A prison guard witnesses extraordinary events on death row.'),
('Se7en','Movie','David Fincher',1995,'Detectives pursue a killer whose crimes follow the seven deadly sins.'),
('The Usual Suspects','Movie','Bryan Singer',1995,'A survivor recounts the events behind a deadly harbor explosion.'),
('La La Land','Movie','Damien Chazelle',2016,'An actor and a musician pursue love and ambition in Los Angeles.'),
('Mad Max: Fury Road','Movie','George Miller',2015,'Rebels flee a tyrant across a post-apocalyptic wasteland.'),
('Get Out','Movie','Jordan Peele',2017,'A visit to meet a girlfriend family reveals a disturbing secret.'),
('Everything Everywhere All at Once','Movie','Daniel Kwan and Daniel Scheinert',2022,'A woman is swept into an adventure across multiple universes.'),
('The Grand Budapest Hotel','Movie','Wes Anderson',2014,'A concierge and lobby boy become involved in a valuable inheritance.'),
('Arrival','Movie','Denis Villeneuve',2016,'A linguist tries to communicate with mysterious visitors.'),
('Moonlight','Movie','Barry Jenkins',2016,'A young man searches for identity and belonging across three chapters.'),
('Blade Runner 2049','Movie','Denis Villeneuve',2017,'A replicant officer uncovers a secret that could change society.'),
('Oppenheimer','Movie','Christopher Nolan',2023,'A physicist leads the effort to build the first atomic bomb.'),
('Barbie','Movie','Greta Gerwig',2023,'Barbie leaves her world on a journey of self-discovery.'),
('Breaking Bad','TV Show','Vince Gilligan',2008,'A chemistry teacher enters the illegal drug trade.'),
('The Sopranos','TV Show','David Chase',1999,'A mob boss balances family life and criminal leadership.'),
('Game of Thrones','TV Show','David Benioff and D. B. Weiss',2011,'Noble families fight for control of a fantasy kingdom.'),
('The Wire','TV Show','David Simon',2002,'Baltimore is examined through police, crime, schools, and politics.'),
('Stranger Things','TV Show','The Duffer Brothers',2016,'Friends encounter secret experiments and a supernatural dimension.'),
('The Office','TV Show','Greg Daniels',2005,'Coworkers navigate everyday life at a paper company.'),
('Better Call Saul','TV Show','Vince Gilligan and Peter Gould',2015,'A small-time attorney gradually becomes Saul Goodman.'),
('Succession','TV Show','Jesse Armstrong',2018,'A powerful family competes to control its media company.'),
('The Crown','TV Show','Peter Morgan',2016,'The reign and personal life of Queen Elizabeth II are dramatized.'),
('The Mandalorian','TV Show','Jon Favreau',2019,'A lone bounty hunter travels the outer reaches of the galaxy.'),
('Ted Lasso','TV Show','Bill Lawrence, Jason Sudeikis, Brendan Hunt and Joe Kelly',2020,'An American football coach leads an English soccer team.'),
('The Last of Us','TV Show','Craig Mazin and Neil Druckmann',2023,'Two survivors cross a United States transformed by infection.'),
('Black Mirror','TV Show','Charlie Brooker',2011,'Anthology stories examine technology and modern society.'),
('Fleabag','TV Show','Phoebe Waller-Bridge',2016,'A witty woman navigates grief, family, and relationships in London.'),
('The Bear','TV Show','Christopher Storer',2022,'A chef returns home to run his family sandwich shop.');

-- Fictional users. Demo passwords are password1 through password10.
INSERT INTO users (u_username, u_email, u_password) VALUES
('gabriel_davalley','gabriel.davalley@example.com','scrypt:32768:8:1$5fc7mgZg5CUGxCMZ$6617867775351237bf40f723773ff592f823697878773fc7af2ebdab4c6576fe5e4f868f8f2d1b8b1b7323f1dee4e36b21f356b947942fab88ee512736475ca7'),
('joanna_gdog','j.dog@example.com','scrypt:32768:8:1$tVkL5jjaJUeraDBA$3374d6e5019f0aebf917e4ec0f24fe4f145cbce2096e97a6a92bba1fb43d1149f48d47f6b8bba2fc9e4a6084aa96b348b67b2e5ecacb44687e41c6bc0d5af512'),
('manya_coder','code.m@example.com','scrypt:32768:8:1$X1YTCyCPNhASMzmj$eaa1fa04ba37315346d9412176b47bb07ff5667d63d687404d7b77a8cdffc2ac9ae972da78ded7cc0a1b01a9fdea71503f63543b693d972cea7df16adbc7b164'),
('prithinator','prithvi.asu@example.com','scrypt:32768:8:1$uCy4oA0cL5ek6IzT$a61fb5c2669f526cc101e58c6bdfb99c710e2fa23a7d82a68d3217c3e9792e890de1f3b8299bd96076a1b2de4a4dc4b756909fd6150a5c8546b6fee63b71ad80'),
('casey_ngu','casey.nguyen@example.com','scrypt:32768:8:1$JnT6QqBWYUlCn8Pf$2949ba746502f9fc343a4db407a48492a7e4348061008da7f15cb15c15bed706dfae5c1ca4fb60505fdf30eaaf54e235f94bac867c7d9f0da6a9cabf74c27fbe'),
('jor_kim','jordan.kim@example.com','scrypt:32768:8:1$jBJG6Uy5OZqgS5N7$14e67f6343965f7e40d5e9e17f02c6af1f36217895ac5898dcdee9034093d1b9beda2ccd096af405d9aa7fc5f57f78744bc97183ff76fa9b5ca909b5d0f28354'),
('riley_smith','riley.smith@example.com','scrypt:32768:8:1$JfrPsrau8booIlPX$bf6befba2c451177cfc5a3a0d487c682f3e206d55f5f202fec291789a4c216e5c6e04ad762181566fcfb4ba235a9e611207e147e9800a343132e46ecd1a1603f'),
('avery_jones','avery.jones@example.com','scrypt:32768:8:1$XPulfeyykMLzWzJ7$8300b839f4b9c0b25d5721ec998b7b1d6c73a697141a5b23648a916face75c1b14007552034f026a3325193158e59479aee6f2acb21b7f1133b0edb15b270d51'),
('quinn_davis','quinn.davis@example.com','scrypt:32768:8:1$yn0kYQvBmObWnlDI$a0f07a604883ca6bb200b2de25d738f3546e2d40b41bc5a6787beaee21d09b2ae89cacc35deaf62ecc835eb9e2d909736e7df640b3a27083d0516b631f73c0fb'),
('skyler_wilson','skyler.wilson@example.com','scrypt:32768:8:1$vJY6gO8CEWUijQ7c$08028722bc3817049a428bec0eca665d4c791cbbc40804754f4a1dd939c3f5365fa9c3d613c31a0557d37e1f61116cfbfbf36f11212da3292d187cc97a3a6d1c');

-- 50 watchlist entries (five per user).
INSERT INTO watchlist (u_id, m_id, wl_list_title, wl_watch_status) VALUES
(1,1,'Favorites','Completed'),(1,7,'Favorites','Completed'),(1,36,'Next Up','Watching'),(1,41,'Next Up','Planning'),(1,48,'Next Up','Planning'),
(2,10,'Animation & More','Completed'),(2,20,'Animation & More','Completed'),(2,12,'Weekend Queue','Planning'),(2,45,'Weekend Queue','Watching'),(2,50,'Weekend Queue','Planning'),
(3,3,'Must Watch','Completed'),(3,11,'Must Watch','Completed'),(3,17,'Must Watch','Planning'),(3,38,'TV Nights','Watching'),(3,43,'TV Nights','Planning'),
(4,2,'Classics','Completed'),(4,9,'Classics','Completed'),(4,18,'Classics','Planning'),(4,39,'Series Queue','Watching'),(4,42,'Series Queue','Planning'),
(5,6,'Feel Good','Completed'),(5,19,'Feel Good','Completed'),(5,26,'Feel Good','Planning'),(5,46,'Comedy Shows','Watching'),(5,49,'Comedy Shows','Planning'),
(6,14,'Epic Stories','Completed'),(6,21,'Epic Stories','Completed'),(6,27,'Action Queue','Planning'),(6,40,'Action Queue','Watching'),(6,47,'Action Queue','Planning'),
(7,13,'Thrillers','Completed'),(7,24,'Thrillers','Completed'),(7,28,'Thrillers','Planning'),(7,37,'Prestige TV','Watching'),(7,44,'Prestige TV','Planning'),
(8,16,'Music & Drama','Completed'),(8,22,'Music & Drama','Completed'),(8,32,'Award Winners','Planning'),(8,35,'Award Winners','Watching'),(8,50,'Award Winners','Planning'),
(9,8,'Science Fiction','Completed'),(9,31,'Science Fiction','Completed'),(9,33,'Science Fiction','Planning'),(9,41,'TV Queue','Watching'),(9,48,'TV Queue','Planning'),
(10,4,'Top Picks','Completed'),(10,15,'Top Picks','Completed'),(10,29,'Top Picks','Planning'),(10,36,'Binge List','Watching'),(10,43,'Binge List','Planning');

-- 50 reviews; each (user, media) pair is unique.
INSERT INTO review (u_id, m_id, r_rating, r_review_text) VALUES
(1,1,5,'Powerful performances and an unforgettable ending.'),(1,7,5,'A clever idea executed with confidence.'),(1,12,5,'Sharp, funny, and full of surprises.'),(1,36,5,'A tense character study from beginning to end.'),(1,41,4,'Stylish and consistently entertaining.'),
(2,2,5,'A landmark crime drama with excellent performances.'),(2,10,5,'Beautiful animation and imaginative storytelling.'),(2,20,4,'A moving story with memorable music.'),(2,45,4,'The friendships make the mystery work.'),(2,50,5,'Fast, stressful, and surprisingly heartfelt.'),
(3,3,5,'A gripping superhero film with a great villain.'),(3,11,5,'Ambitious science fiction with real emotion.'),(3,17,4,'The rivalry keeps every scene interesting.'),(3,38,4,'Huge in scope and packed with memorable moments.'),(3,43,5,'Excellent writing and complicated characters.'),
(4,4,4,'Inventive structure and endlessly quotable dialogue.'),(4,9,5,'A compelling rise-and-fall story.'),(4,18,5,'Patient suspense and iconic production design.'),(4,39,5,'Detailed storytelling with a remarkable lead performance.'),(4,42,5,'A slow transformation told with precision.'),
(5,5,5,'A rich fantasy adventure that still feels immersive.'),(5,6,4,'Warm, funny, and emotionally direct.'),(5,19,5,'A nearly perfect time-travel adventure.'),(5,46,4,'Comforting comedy with an excellent ensemble.'),(5,49,5,'Funny, honest, and unlike anything else.'),
(6,8,5,'Influential action and thought-provoking science fiction.'),(6,14,4,'Grand spectacle anchored by a strong central performance.'),(6,21,5,'Intense battle scenes and genuine humanity.'),(6,40,4,'A strong blend of western and space adventure.'),(6,47,5,'Emotional and faithful to its characters.'),
(7,13,5,'A chilling thriller with tremendous acting.'),(7,24,5,'Dark, methodical, and visually striking.'),(7,28,4,'Smart social horror with escalating tension.'),(7,37,5,'Complex family drama with a distinctive voice.'),(7,44,4,'Thoughtful stories that linger after each episode.'),
(8,16,5,'The music and performances create incredible tension.'),(8,22,5,'Energetic filmmaking with vivid characters.'),(8,32,5,'Quiet, intimate, and deeply affecting.'),(8,35,4,'Bright production design and playful humor.'),(8,50,5,'Every episode balances pressure and compassion.'),
(9,23,5,'Long but deeply moving and beautifully performed.'),(9,31,5,'An intelligent first-contact story about language.'),(9,33,5,'Gorgeous visuals and patient world building.'),(9,41,4,'A polished historical drama with strong performances.'),(9,48,4,'Uneven by design, but the best episodes are excellent.'),
(10,25,4,'A twisty mystery supported by a strong ensemble.'),(10,29,5,'Wildly inventive and unexpectedly emotional.'),(10,30,4,'Precise visual comedy and charming characters.'),(10,34,5,'Dense, serious, and technically impressive.'),(10,36,5,'One of television most satisfying character arcs.');
