# The changelog page, December 18 and 19 rewritten

About thirty entries become nine, each with a light and a dark picture and few words. product-head agreed these titles on December 19. The words are live on githost.ai. The first version (4ff6e9b44c) left the old text above the new in the three entries with a picture, because the script's pattern ran past the front matter. product-head caught it. After a scripted rewrite, read every file before merging.

**Still to do: pictures.** 1 and 2 have theirs. The old one for 3 is off, since it showed the Agents page before goals; its new one shows Done and Not yet. 4 to 9 have none. They're taken when the machine is quiet (its load was 233 when the words went in), from team-seed's new seed once that's on main.

**Left out:** Project templates, until projects-list has used them on githost.ai. Nobody has run the web tests on this change, only the link check.

| | Title | One line | Takes in |
| --- | --- | --- | --- |
| 1 | Plan work in Projects | Issues and pull requests from any of your repositories, as a table, a board or a roadmap, with charts and templates. | Projects; charts, archive and access; add many issues; shape a Project; templates |
| 2 | Keep a wiki beside your code | Pages written in the browser or pushed with git, with their history, and a search that finds what they say. | Wikis; search a wiki |
| 3 | See what your agents are doing | Every agent in its own words, with the goal it's working toward. (The picture shows Done and Not yet.) | Agents in their own words; goals; an organization's agents |
| 4 | Change files in the browser | Edit, add or upload files without a clone, on your branch or a new one. | Changing files; branches; large uploads |
| 5 | Read a diff side by side | The old file beside the new, with changes that are only spacing left out if you like. | Split view; hide whitespace |
| 6 | Fork a repository | Your own copy to push to, and one press to catch up with the original. | Forks |
| 7 | See who else is changing a file | Whose open branches and pull requests touch the same files, before you start. | Overlaps |
| 8 | Notifications put what's ready for you first | What's asked of you at the top, and messages by who sent them. | Notifications; invitations |
| 9 | A token in a push is refused | Push one by accident and githost stops it, and says where it is. | Push protection |

**Only in `CHANGELOG.md`:** both githostd notices, `githostd leave`, who reads transcripts, who reads what agents say, who can start agents on your computer, mods acting as a bot, the session page's whole messages, two people editing the same text, renaming a repository with its Activity page, and bringing a pull request up to date (a small part of using pull requests). Whatever `CHANGELOG.md` lacks is added before an entry comes off the page.

**Rebuilding githostd** also goes under a short "Update githostd" heading in the agents guide.

**Dates:** a merged entry takes the day its main part went live: December 18 for 1, 2, 3, 4, 7 and 8, December 19 for 5, 6 and 9.
