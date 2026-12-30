# Road to Alfred

Custom agent skills for Google Antigravity and other agents that follow the `SKILL.md` format. Each skill lives in its own folder under `skills/` and can be installed globally, added to a single repository, or picked individually.

## Included skills

| Skill | Folder | What it does |
| :--- | :--- | :--- |
| `adhd-assistant` | [`skills/adhd-assistant`](skills/adhd-assistant/SKILL.md) | Formats responses for low friction: action on line 1, numbered steps, time estimates, and one concrete next step. |
| `council-of-high-intelligence` | [`skills/council-of-high-intelligence`](skills/council-of-high-intelligence/SKILL.md) | Runs structured multi-round debates across 18 historical and technical personas to stress-test hard decisions. |
| `executive-assistant` | [`skills/executive-assistant`](skills/executive-assistant/SKILL.md) | Enforces direct, analytical responses that lead with the conclusion, tradeoffs, and verifiable actions. |
| `humanizer` | [`skills/humanizer`](skills/humanizer/SKILL.md) | Edits prose to remove common AI writing patterns without changing facts or meaning. |

## Installation

Clone this repository first:

```bash
git clone https://github.com/MahmoudMElsabi/road-to-alfred.git
cd road-to-alfred
```

### Option 1: Install globally (all projects)

Global skills go in `~/.gemini/config/skills/` and load across every workspace on your machine.

Using the install script:

```bash
./install.sh
```

Or copy them manually:

```bash
mkdir -p ~/.gemini/config/skills
cp -r skills/* ~/.gemini/config/skills/
```

### Option 2: Install into a single repository (team-shared)

Project skills go in `.agents/skills/` at the root of a repository. Antigravity discovers them automatically when you work inside that repo.

Using the install script:

```bash
./install.sh --project /path/to/your-repo
```

Or copy them manually:

```bash
mkdir -p /path/to/your-repo/.agents/skills
cp -r skills/* /path/to/your-repo/.agents/skills/
```

### Option 3: Install one skill

Pass `--skill <name>` to install only the skill you want:

```bash
./install.sh --skill adhd-assistant
./install.sh --project /path/to/your-repo --skill humanizer
```

### Option 4: Add a skill inside Antigravity Chat / App

If you use Antigravity without a local checkout, open any `skills/<skill-name>/SKILL.md` file in this repo, copy its full contents (including the YAML frontmatter between `---` lines), and save it as a custom skill in your Antigravity settings or ask your agent to save it.

## How discovery works

Each skill folder contains a `SKILL.md` file with `name` and `description` frontmatter. Antigravity reads only the metadata first and loads the full instructions when a skill triggers.

If a skill exists in both locations, workspace skills in `.agents/skills/` take precedence over global skills in `~/.gemini/config/skills/`.

## Updating or removing skills

To update after pulling new changes from this repo, re-run `./install.sh`.

To remove a skill, delete its folder from the install directory:

```bash
rm -rf ~/.gemini/config/skills/<skill-name>
```

## Attributions

- `humanizer`: adapted from [blader/humanizer](https://github.com/blader/humanizer) (Copyright (c) 2025 Siqi Chen, MIT License). Pattern definitions draw on Wikipedia's ["Signs of AI writing"](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing) (CC BY-SA 4.0).
- `council-of-high-intelligence`: adapted from [0xNyk/council-of-high-intelligence](https://github.com/0xNyk/council-of-high-intelligence) (Copyright (c) 2026 nyk, MIT License).

See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for full notices and license links.

## License

MIT. See [LICENSE](LICENSE) and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
