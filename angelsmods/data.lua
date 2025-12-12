--INITIALIZE
angelsmods = angelsmods or {}
angelsmods.functions = angelsmods.functions or {}
angelsmods.functions.store = angelsmods.functions.store or {}
angelsmods.functions.store.update = angelsmods.functions.store.update or {}
angelsmods.functions.store.make = angelsmods.functions.store.make or {}
angelsmods.triggers = angelsmods.triggers or {}

--TRIGGER CHECKS
angelsmods.triggers.stack_size = settings.startup["angels-stack-size"].value

--LOAD FUNCTIONS
require("prototypes.functions")

--LOAD PROTOTYPES
require("prototypes.items")