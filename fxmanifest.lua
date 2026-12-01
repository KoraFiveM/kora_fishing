name "Kora Fishing"
author "Kora"
description " Fishing For The Kora Framework"
fx_version "cerulean"
game "gta5"
dependency 'kora_lib'
dependency 'kora_target'
version '1.0.0'

dependency {
	'kora_core',
	'kora_skills',
	'kora_inventory'
}
client_scripts {
	-- functions.lua first, then the rest in the order 'client/**.lua' gave (the glob loaded functions.lua twice).
	'client/functions.lua',
	'client/blips.lua',
	'client/breakdown.lua',
	'client/client_catalog.lua',
	'client/fishing.lua',
	'client/sales.lua',
	'client/shops.lua',
}

server_scripts {
	'server/**.lua'
}

shared_scripts {
    '@kora_lib/init.lua',
	'@kora_core/init.lua',
	'shared/**.lua',
}

lua54 'yes'

-- kora_qa: Gherkin test scenarios (converted legacy tests), see [kora]/kora_qa/README.md
qa_feature '.workspace/qa/*.feature'

files {
    'locales/*.lua'
}

