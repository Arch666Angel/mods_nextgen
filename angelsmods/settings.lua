--INITIALIZE
angelsmods = angelsmods or {}
angelsmods.settings = angelsmods.settings or {}

--LOAD PROTOTYPES
data:extend({
  {
    type = "int-setting",
    name = "angels-stack-size",
    setting_type = "startup",
    default_value = 200,
    minimum_value = 200,
    maximum_value = 1000,
    order = "a",
  },
})