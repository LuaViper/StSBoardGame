class_name AbstractDungeon

var ruleset:Ruleset
var action_manager := ActionManager.new()
var token_manager := PhysicalTokenManager.new()

var players = {}

# Contains all physical and imagined cards by ID.
# New cards are added to the list whenever AbstractCard._init happens.
#	As a consequence, this may contain cards that are not relevant to the current dungeon
#	(including everything that was created when CardLibrary was set up).
var cards = {}

var test_player

func _init():
	ruleset = Ruleset.new()
	test_player = SandboxPlayer.new()
	test_player.id = 0
	players[test_player.id] = test_player
	

func register_card(card:AbstractCard):
	cards[card.id]=card

func clear_card_list():
	cards = {}
	AbstractCard.next_id = 0
