extends Node

var high_score 
var last_score 

var animal_dict = { "animals":
[ { "name": "Zebra", "unlocked": false, "idle_anim": "zebra_idle", "walk_anim": "zebra_walk" }, 
{ "name": "Pig", "unlocked": false, "idle_anim": "pig_idle", "walk_anim": "pig_walk" },
{ "name": "Goldfish", "unlocked": false, "idle_anim": "goldfish_idle", "walk_anim": "goldfish_walk" },
{ "name": "Racoon", "unlocked": false, "idle_anim": "racoon_idle", "walk_anim": "racoon_walk" },
{ "name": "Rat", "unlocked": false, "idle_anim": "rat_idle", "walk_anim": "rat_walk" },
{ "name": "Starfish", "unlocked": false, "idle_anim": "starfish_idle", "walk_anim": "starfish_walk" },
{ "name": "Toucan", "unlocked": false, "idle_anim": "toucan_idle", "walk_anim": "toucan_walk" },
{ "name": "Walrus", "unlocked": false, "idle_anim": "walrus_idle", "walk_anim": "walrus_walk" }] }
