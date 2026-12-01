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
	'client/functions.lua',
	'client/**.lua',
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

server_script 'server/kora_versioncheck.lua'
