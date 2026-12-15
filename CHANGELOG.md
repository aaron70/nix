# Changelog

## [0.3.0](https://github.com/aaron70/nix/compare/v0.2.0...v0.3.0) (2026-12-15)


### Features

* **anvil/userModules:** Change `forUser` to `withUserConfig` userModule ([#60](https://github.com/aaron70/nix/issues/60)) ([07be7fa](https://github.com/aaron70/nix/commit/07be7fa31087c00ea804ac8acfa5e9e199d6d949))
* **CI:** Add explain error to check PR workflow ([#95](https://github.com/aaron70/nix/issues/95)) ([79877d6](https://github.com/aaron70/nix/commit/79877d6acaa89ac798ed6f0a03649237f791386d))
* **completions:** Add CLI completions to different programs ([#78](https://github.com/aaron70/nix/issues/78)) ([5acd5e7](https://github.com/aaron70/nix/commit/5acd5e7e4ab89d5fb5dfde94c7d503a302c66cb0))
* **configurations/boot:** Create lanzaboote variant for Enable Secure Boot  ([#92](https://github.com/aaron70/nix/issues/92)) ([b34bfc7](https://github.com/aaron70/nix/commit/b34bfc77fbeebaa48f551fdf0f5c8c20fc02f852))
* **configurations/flake:** Add gh token so the flake uses the GH API authenticated rate limits ([#91](https://github.com/aaron70/nix/issues/91)) ([7dad647](https://github.com/aaron70/nix/commit/7dad6477f66832d65f229d439d4ee8cb8417bb04))
* **desktop/monitors:** Refactor monitors options and configurations ([#95](https://github.com/aaron70/nix/issues/95)) ([79877d6](https://github.com/aaron70/nix/commit/79877d6acaa89ac798ed6f0a03649237f791386d))
* **feature/tailscale:** Allow development TCP ports ([#87](https://github.com/aaron70/nix/issues/87)) ([15a2700](https://github.com/aaron70/nix/commit/15a2700ea2d6f6ddda39c020e02fbd70c34124f4))
* **features/gaming:** Disable ryubing and heroic launcher for lack of use ([#63](https://github.com/aaron70/nix/issues/63)) ([d4d0660](https://github.com/aaron70/nix/commit/d4d06609be40bb8bf82414d773da6992963ebcc6))
* **features/network:** Network audit ([#76](https://github.com/aaron70/nix/issues/76)) ([3bb73f1](https://github.com/aaron70/nix/commit/3bb73f173aa4c9721ff01c535eb6fab7eaaab223))
* **features/ollama:** Add ollama service ([#61](https://github.com/aaron70/nix/issues/61)) ([5d255b8](https://github.com/aaron70/nix/commit/5d255b8f402f137316318a94ee3adf75cb0dc3f4))
* **features/ollama:** Enable Ollama for pc and laptop hosts ([#88](https://github.com/aaron70/nix/issues/88)) ([4f272db](https://github.com/aaron70/nix/commit/4f272db652195e17e28f5626a0b46bbed8b1618d))
* **features/tailscale:** Add tailscale feature ([#73](https://github.com/aaron70/nix/issues/73)) ([a249288](https://github.com/aaron70/nix/commit/a2492882b05b05b7b88752f6153e29f86a594fbb))
* **modules:** Add assertions and warnings to modules ([#75](https://github.com/aaron70/nix/issues/75)) ([75cc78d](https://github.com/aaron70/nix/commit/75cc78d3b7aa632f3377355e524e01dbc6b6d0c2))
* **programs/discord:** Add Discord program ([#74](https://github.com/aaron70/nix/issues/74)) ([54d0311](https://github.com/aaron70/nix/commit/54d0311b61be70ae656f4a7e93a45e6f795771e6))
* **programs/lazygit:** Add lazygit program and configurations ([#83](https://github.com/aaron70/nix/issues/83)) ([575718d](https://github.com/aaron70/nix/commit/575718d2e345e5c4c28fbf64f70e8babeaf1fb03))
* **programs/luciole:** Add luciole program and remove nautilus ([#82](https://github.com/aaron70/nix/issues/82)) ([5a86b13](https://github.com/aaron70/nix/commit/5a86b134e7d6207e0fae62903d68610bcd6e78d7))
* **programs/noctalia:** Add desktop widgets (Clock and MediaPlayer) ([#57](https://github.com/aaron70/nix/issues/57)) ([da2b906](https://github.com/aaron70/nix/commit/da2b906728e03b3e4a9e5ddb712e654731a988e2))
* **programs/oh-my-posh:** Add nix-shell and python env indicators ([#80](https://github.com/aaron70/nix/issues/80)) ([7c193a6](https://github.com/aaron70/nix/commit/7c193a6e285f0cc5ef96126871e1eaaf43b962b2))
* **programs/pi:** Add extension manager ([#66](https://github.com/aaron70/nix/issues/66)) ([3051234](https://github.com/aaron70/nix/commit/30512349e078ce7a4bf6c461ffc08dbdd5ce7e54))
* **programs/pi:** Add extensions, theme and configurations to PI ([#72](https://github.com/aaron70/nix/issues/72)) ([bb10963](https://github.com/aaron70/nix/commit/bb1096300dfc11f9d60beedf2d2e5674be62020a))
* **programs/pi:** Add PI coding agent ([#65](https://github.com/aaron70/nix/issues/65)) ([cd44ee0](https://github.com/aaron70/nix/commit/cd44ee04084ba6bea2867f6bc4b62cd4bb042e9d))
* **programs/pi:** Add Q/A extension ([#70](https://github.com/aaron70/nix/issues/70)) ([eced4b6](https://github.com/aaron70/nix/commit/eced4b67158b8bdaab39e234c0171bf41a4fde24))
* **programs/pi:** Remove PI Jail ([#85](https://github.com/aaron70/nix/issues/85)) ([beb1786](https://github.com/aaron70/nix/commit/beb1786adb290f73e141a93fdee6b867020dedd2))
* **programs/rex:** Add Rex terminal ([#62](https://github.com/aaron70/nix/issues/62)) ([d680793](https://github.com/aaron70/nix/commit/d68079369f5a02743ef11df0d8d041f2fdcc63c6))
* **programs/shell:** Add an alias for nix develop command ([#79](https://github.com/aaron70/nix/issues/79)) ([3799c19](https://github.com/aaron70/nix/commit/3799c19f07aed23a925b7e90da3de69b2e0a7f24))
* **programs/tailscale:** Enable tailscale ssh ([#77](https://github.com/aaron70/nix/issues/77)) ([b0b6f15](https://github.com/aaron70/nix/commit/b0b6f152d4ac8b7c93822a7dba847ad64d98bb6a))
* **resources/wallpapers:** Add a new collection of wallpapers ([#58](https://github.com/aaron70/nix/issues/58)) ([db76a7f](https://github.com/aaron70/nix/commit/db76a7f299078e7239d1a7b5825a645a2d1eefe8))


### Fixes

* **CI/release:** Fix the cronjob expression for releases ([#54](https://github.com/aaron70/nix/issues/54)) ([43168df](https://github.com/aaron70/nix/commit/43168dfb59bc5b680cb3d58ef65cf19abab4b4c6))
* **configurations/nixos:** Add missing substituters to nix.settings ([#89](https://github.com/aaron70/nix/issues/89)) ([9690a56](https://github.com/aaron70/nix/commit/9690a56e4251baa43923f48c7ee9fc3b8b1cb6f1))
* **features/gaming:** Disable pokemmo package since causing build error ([#63](https://github.com/aaron70/nix/issues/63)) ([d4d0660](https://github.com/aaron70/nix/commit/d4d06609be40bb8bf82414d773da6992963ebcc6))
* **modules:** Fix evaluation warnings ([75cc78d](https://github.com/aaron70/nix/commit/75cc78d3b7aa632f3377355e524e01dbc6b6d0c2))
* **programs/pi:** Extension manager managed itself ([#69](https://github.com/aaron70/nix/issues/69)) ([3078619](https://github.com/aaron70/nix/commit/307861936cbc33a55d3eb43f7e660c8dde6621fa))
* **programs/pi:** Give jailed PI write access to nix flake ([#68](https://github.com/aaron70/nix/issues/68)) ([f7e0938](https://github.com/aaron70/nix/commit/f7e09389764b843bfc08eb55f320c90ddee534f7))
* **programs/rex:** Fix Rex module ([#86](https://github.com/aaron70/nix/issues/86)) ([49516a1](https://github.com/aaron70/nix/commit/49516a19016892d7e00913365c77d6ed9f1699e1))
* **programs/tmux:** Fix tmux popups theme colors ([#64](https://github.com/aaron70/nix/issues/64)) ([e91f1f5](https://github.com/aaron70/nix/commit/e91f1f5142c418ca001f74ae7a489d70b557c5bb))

## [0.2.0](https://github.com/aaron70/nix/compare/v0.1.0...v0.2.0) (2026-10-20)


### Features

* **configurations/network:** Add wifi configuration declaratively ([#52](https://github.com/aaron70/nix/issues/52)) ([7d1d6d5](https://github.com/aaron70/nix/commit/7d1d6d5c864b6cfb6f18fd25562579ab2a4b8088))
* **documentation/README:** Improve readme documentation ([#50](https://github.com/aaron70/nix/issues/50)) ([7fd49a8](https://github.com/aaron70/nix/commit/7fd49a89e4050e51145ded59123e9badcaac729f))
* **features/sops:** Now exports SOPS_AGE_KEY_FILE for sudo env ([7fd49a8](https://github.com/aaron70/nix/commit/7fd49a89e4050e51145ded59123e9badcaac729f))
* **programs/kitty:** Add a "with-background" variant ([f0447de](https://github.com/aaron70/nix/commit/f0447de2842d8b9aa45fe4f2df9bb6fd0194347f))
* **programs/shell:** User root uses the wrapped shell and editor ([7d1d6d5](https://github.com/aaron70/nix/commit/7d1d6d5c864b6cfb6f18fd25562579ab2a4b8088))
* **programs/terminal:** Simplify terminal program, to support terminal variants ([f0447de](https://github.com/aaron70/nix/commit/f0447de2842d8b9aa45fe4f2df9bb6fd0194347f))
* **programs/terminal:** Simplify terminal program, to support terminal variants ([#51](https://github.com/aaron70/nix/issues/51)) ([f0447de](https://github.com/aaron70/nix/commit/f0447de2842d8b9aa45fe4f2df9bb6fd0194347f))
* **users/aaronv:** Add go/bin to the PATH ([e3a27b5](https://github.com/aaron70/nix/commit/e3a27b5a19626f2e3db5f870ad706188d7613a64))


### Fixes

* **programs/zsh:** fix autosuggest weird behavior ([e3a27b5](https://github.com/aaron70/nix/commit/e3a27b5a19626f2e3db5f870ad706188d7613a64))

## [0.1.0](https://github.com/aaron70/nix/compare/v0.1.0...v0.1.0) (2026-10-17)


### Features

* Add GH Workflow to check build on every PR ([#5](https://github.com/aaron70/nix/issues/5)) ([0ce118d](https://github.com/aaron70/nix/commit/0ce118dc3f3a8c4e04eefed3dc2d9f767962cbe7))
* **anvil/lib:** Add inheritPreferences and usePreferences modules ([#25](https://github.com/aaron70/nix/issues/25)) ([f8156b3](https://github.com/aaron70/nix/commit/f8156b3f785f5fbed5a23610234a5999867bedd4))
* **CI/automated-release:** Create workflows for automated releases ([#7](https://github.com/aaron70/nix/issues/7)) ([77b904c](https://github.com/aaron70/nix/commit/77b904ccad920d6b73824bd05488bca2e2d61df3))
* **CI/checks:** Fix skip `Build` step condition ([#14](https://github.com/aaron70/nix/issues/14)) ([dd95cbe](https://github.com/aaron70/nix/commit/dd95cbe6ebfcc653ab44f549ddfeed1a89278e66))
* **ci/pr-checks:** Creating a CI gate for branch ruleset ([#47](https://github.com/aaron70/nix/issues/47)) ([f2a9bf4](https://github.com/aaron70/nix/commit/f2a9bf4a4ec313c0618c23ebe8144064e9f32275))
* **CI/update-flake:** Create workflow to automatically update the flake.lock periodically ([#11](https://github.com/aaron70/nix/issues/11)) ([1e893c6](https://github.com/aaron70/nix/commit/1e893c61efb2545edbe20f157cd97d3a69615d40))
* **configurations:** Adding configurations ([#44](https://github.com/aaron70/nix/issues/44)) ([e7e7d6d](https://github.com/aaron70/nix/commit/e7e7d6d3221ff3cf24cdc8ec884071467fbaecd0))
* **darwin:** Add support for darwin modules, users and hosts ([#18](https://github.com/aaron70/nix/issues/18)) ([d0ed9d2](https://github.com/aaron70/nix/commit/d0ed9d2295075adb050c7422295407e0f1e4e8e3))
* **features/gaming:** Gaming improvements ([#38](https://github.com/aaron70/nix/issues/38)) ([c262bc9](https://github.com/aaron70/nix/commit/c262bc9216d33000d9a0f494b336f04ea9bc9ca8))
* **nixos:** Poweroff monitors when shutdown ([#33](https://github.com/aaron70/nix/issues/33)) ([3be0baa](https://github.com/aaron70/nix/commit/3be0baa2f42783ca142b3294e31290d117bdcd4b))
* **programs/atuin:** Atuin configuration for sync machines ([#41](https://github.com/aaron70/nix/issues/41)) ([9e77227](https://github.com/aaron70/nix/commit/9e77227955879b895f3b9987e6662757ae313903))
* **programs/desktop:** Simplify desktop program integration with Window Managers ([#31](https://github.com/aaron70/nix/issues/31)) ([a4f5d84](https://github.com/aaron70/nix/commit/a4f5d84af6a869be9f2631a39f42802033b096a6))
* **programs/discord:** Use Vesktop client instead of Discord ([#40](https://github.com/aaron70/nix/issues/40)) ([994e8c7](https://github.com/aaron70/nix/commit/994e8c793ff607b5944698e28e40e65d45e453a0))
* **programs/niri:** Configure workspaces to open on specific monitors ([#39](https://github.com/aaron70/nix/issues/39)) ([1edefb2](https://github.com/aaron70/nix/commit/1edefb2ae7201ec600bfae0565e10e4b780ceada))
* **programs/niri:** Refactor Niri configurations ([#35](https://github.com/aaron70/nix/issues/35)) ([b49d568](https://github.com/aaron70/nix/commit/b49d5688d41c2d6241be88b24eda30ace3120377))
* **programs/umbriel:** Add Umbriel program ([#32](https://github.com/aaron70/nix/issues/32)) ([c39ba97](https://github.com/aaron70/nix/commit/c39ba97629478181cd1251c7c22e179ab2b0a889))
* **programs/zen:** Add custom settings to zen ([#23](https://github.com/aaron70/nix/issues/23)) ([e154e8d](https://github.com/aaron70/nix/commit/e154e8dbad9026e185f20126835cbd2b4eb82af5))
* **resources/wallpapers:** Add more beautiful wallpapers ([#24](https://github.com/aaron70/nix/issues/24)) ([d50f481](https://github.com/aaron70/nix/commit/d50f481e3a344a0dccdbdfe969d9c96954ca35cd))
* **resources/wallpapers:** Add two new wallpapers ([#19](https://github.com/aaron70/nix/issues/19)) ([a40ccb1](https://github.com/aaron70/nix/commit/a40ccb1a150898561d543d6b65ba4e6643c146bf))


### Fixes

* **CI/checks:** Renamed to pr-checks and now only runs agaisnt prs ([#12](https://github.com/aaron70/nix/issues/12)) ([2cd4787](https://github.com/aaron70/nix/commit/2cd47870b5e9b9ff17b5b6f500f2f6192b669a96))
* **ci/release:** Fix release CI workflow ([#45](https://github.com/aaron70/nix/issues/45)) ([5af692f](https://github.com/aaron70/nix/commit/5af692f8266e68cf2ef143d0aa465e45bf7b260e))
* **ci/release:** Fix release CI workflow ([#46](https://github.com/aaron70/nix/issues/46)) ([11b7f28](https://github.com/aaron70/nix/commit/11b7f28fc69a17a5e4e7918995c3cb23bc58752b))


### Chores

* release 0.1.0 ([#15](https://github.com/aaron70/nix/issues/15)) ([b0451ee](https://github.com/aaron70/nix/commit/b0451eea7854c0a012f3774d5f58a64ee14549c9))
