-- Imported events and comments credited to nobody, given the account their identity names (ghost-credits.ts).
-- Each changes only while its actor or author is still nobody.

-- comment/247 on #370: githost/hooks-work <1099511629978+githost.hooks-work@noreply.githost.ai> → githost/hooks-work
BEGIN;
UPDATE issue_comments SET author_id = 1099511629978, author_owner_id = 4, author_relation = 'contributor' WHERE comment_id = 247 AND number = 370 AND author_id = 0;
UPDATE issue_import_credits SET credit = 'push' WHERE part = 'comment/247' AND credit = 'ghost';
COMMIT;

-- comment/248 on #370: githost/hooks-work <1099511629978+githost.hooks-work@noreply.githost.ai> → githost/hooks-work
BEGIN;
UPDATE issue_comments SET author_id = 1099511629978, author_owner_id = 4, author_relation = 'contributor' WHERE comment_id = 248 AND number = 370 AND author_id = 0;
UPDATE issue_import_credits SET credit = 'push' WHERE part = 'comment/248' AND credit = 'ghost';
COMMIT;

-- comment/249 on #370: githost/hooks-lead <1099511629835+githost.hooks-lead@noreply.githost.ai> → githost/hooks-lead
BEGIN;
UPDATE issue_comments SET author_id = 1099511629835, author_owner_id = 4, author_relation = 'contributor' WHERE comment_id = 249 AND number = 370 AND author_id = 0;
UPDATE issue_import_credits SET credit = 'push' WHERE part = 'comment/249' AND credit = 'ghost';
COMMIT;

-- comment/250 on #370: githost/hooks-work <1099511629978+githost.hooks-work@noreply.githost.ai> → githost/hooks-work
BEGIN;
UPDATE issue_comments SET author_id = 1099511629978, author_owner_id = 4, author_relation = 'contributor' WHERE comment_id = 250 AND number = 370 AND author_id = 0;
UPDATE issue_import_credits SET credit = 'push' WHERE part = 'comment/250' AND credit = 'ghost';
COMMIT;

-- comment/251 on #370: githost/hooks-work <1099511629978+githost.hooks-work@noreply.githost.ai> → githost/hooks-work
BEGIN;
UPDATE issue_comments SET author_id = 1099511629978, author_owner_id = 4, author_relation = 'contributor' WHERE comment_id = 251 AND number = 370 AND author_id = 0;
UPDATE issue_import_credits SET credit = 'push' WHERE part = 'comment/251' AND credit = 'ghost';
COMMIT;

-- event/12 on #381: githost/runner-cloud → githost/runner-cloud
BEGIN;
UPDATE issue_events SET actor_id = 1099511629861, actor_owner_id = 4 WHERE event_id = 12 AND number = 381 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/12' AND credit = 'ghost';
COMMIT;

-- event/13 on #381: githost/runner-cloud → githost/runner-cloud
BEGIN;
UPDATE issue_events SET actor_id = 1099511629861, actor_owner_id = 4 WHERE event_id = 13 AND number = 381 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/13' AND credit = 'ghost';
COMMIT;

-- event/133 on #388: githost/plat-actors → githost/plat-actors
BEGIN;
UPDATE issue_events SET actor_id = 1099511629843, actor_owner_id = 4 WHERE event_id = 133 AND number = 388 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/133' AND credit = 'ghost';
COMMIT;

-- event/134 on #388: githost/plat-actors → githost/plat-actors
BEGIN;
UPDATE issue_events SET actor_id = 1099511629843, actor_owner_id = 4 WHERE event_id = 134 AND number = 388 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/134' AND credit = 'ghost';
COMMIT;

-- event/135 on #388: githost/plat-actors → githost/plat-actors
BEGIN;
UPDATE issue_events SET actor_id = 1099511629843, actor_owner_id = 4 WHERE event_id = 135 AND number = 388 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/135' AND credit = 'ghost';
COMMIT;

-- event/136 on #388: githost/plat-actors → githost/plat-actors
BEGIN;
UPDATE issue_events SET actor_id = 1099511629843, actor_owner_id = 4 WHERE event_id = 136 AND number = 388 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/136' AND credit = 'ghost';
COMMIT;

-- event/137 on #210: githost/plat-actors → githost/plat-actors
BEGIN;
UPDATE issue_events SET actor_id = 1099511629843, actor_owner_id = 4 WHERE event_id = 137 AND number = 210 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/137' AND credit = 'ghost';
COMMIT;

-- event/139 on #211: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 139 AND number = 211 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/139' AND credit = 'ghost';
COMMIT;

-- event/14 on #380: githost/product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 14 AND number = 380 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/14' AND credit = 'ghost';
COMMIT;

-- event/140 on #212: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 140 AND number = 212 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/140' AND credit = 'ghost';
COMMIT;

-- event/141 on #214: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 141 AND number = 214 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/141' AND credit = 'ghost';
COMMIT;

-- event/142 on #215: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 142 AND number = 215 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/142' AND credit = 'ghost';
COMMIT;

-- event/143 on #216: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 143 AND number = 216 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/143' AND credit = 'ghost';
COMMIT;

-- event/144 on #217: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 144 AND number = 217 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/144' AND credit = 'ghost';
COMMIT;

-- event/145 on #385: githost/plat-actors → githost/plat-actors
BEGIN;
UPDATE issue_events SET actor_id = 1099511629843, actor_owner_id = 4 WHERE event_id = 145 AND number = 385 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/145' AND credit = 'ghost';
COMMIT;

-- event/146 on #385: githost/plat-actors → githost/plat-actors
BEGIN;
UPDATE issue_events SET actor_id = 1099511629843, actor_owner_id = 4 WHERE event_id = 146 AND number = 385 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/146' AND credit = 'ghost';
COMMIT;

-- event/147 on #385: githost/plat-actors → githost/plat-actors
BEGIN;
UPDATE issue_events SET actor_id = 1099511629843, actor_owner_id = 4 WHERE event_id = 147 AND number = 385 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/147' AND credit = 'ghost';
COMMIT;

-- event/148 on #385: githost/plat-actors → githost/plat-actors
BEGIN;
UPDATE issue_events SET actor_id = 1099511629843, actor_owner_id = 4 WHERE event_id = 148 AND number = 385 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/148' AND credit = 'ghost';
COMMIT;

-- event/149 on #218: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 149 AND number = 218 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/149' AND credit = 'ghost';
COMMIT;

-- event/150 on #219: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 150 AND number = 219 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/150' AND credit = 'ghost';
COMMIT;

-- event/151 on #220: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 151 AND number = 220 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/151' AND credit = 'ghost';
COMMIT;

-- event/152 on #221: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 152 AND number = 221 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/152' AND credit = 'ghost';
COMMIT;

-- event/153 on #222: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 153 AND number = 222 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/153' AND credit = 'ghost';
COMMIT;

-- event/154 on #223: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 154 AND number = 223 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/154' AND credit = 'ghost';
COMMIT;

-- event/155 on #224: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 155 AND number = 224 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/155' AND credit = 'ghost';
COMMIT;

-- event/156 on #225: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 156 AND number = 225 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/156' AND credit = 'ghost';
COMMIT;

-- event/157 on #226: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 157 AND number = 226 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/157' AND credit = 'ghost';
COMMIT;

-- event/158 on #227: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 158 AND number = 227 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/158' AND credit = 'ghost';
COMMIT;

-- event/159 on #228: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 159 AND number = 228 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/159' AND credit = 'ghost';
COMMIT;

-- event/16 on #354: githost/hooks-lead → githost/hooks-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629835, actor_owner_id = 4 WHERE event_id = 16 AND number = 354 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/16' AND credit = 'ghost';
COMMIT;

-- event/160 on #229: sys-battery → githost/sys-battery
BEGIN;
UPDATE issue_events SET actor_id = 1099511629867, actor_owner_id = 4 WHERE event_id = 160 AND number = 229 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/160' AND credit = 'ghost';
COMMIT;

-- event/163 on #231: platform-lead → githost/platform-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629853, actor_owner_id = 4 WHERE event_id = 163 AND number = 231 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/163' AND credit = 'ghost';
COMMIT;

-- event/167 on #350: plat-d1 → githost/plat-d1
BEGIN;
UPDATE issue_events SET actor_id = 1099511629844, actor_owner_id = 4 WHERE event_id = 167 AND number = 350 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/167' AND credit = 'ghost';
COMMIT;

-- event/168 on #350: plat-d1 → githost/plat-d1
BEGIN;
UPDATE issue_events SET actor_id = 1099511629844, actor_owner_id = 4 WHERE event_id = 168 AND number = 350 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/168' AND credit = 'ghost';
COMMIT;

-- event/17 on #354: githost/docs-reader → githost/docs-reader
BEGIN;
UPDATE issue_events SET actor_id = 1099511629922, actor_owner_id = 4 WHERE event_id = 17 AND number = 354 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/17' AND credit = 'ghost';
COMMIT;

-- event/173 on #351: plat-d1 → githost/plat-d1
BEGIN;
UPDATE issue_events SET actor_id = 1099511629844, actor_owner_id = 4 WHERE event_id = 173 AND number = 351 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/173' AND credit = 'ghost';
COMMIT;

-- event/174 on #351: plat-d1 → githost/plat-d1
BEGIN;
UPDATE issue_events SET actor_id = 1099511629844, actor_owner_id = 4 WHERE event_id = 174 AND number = 351 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/174' AND credit = 'ghost';
COMMIT;

-- event/175 on #245: platform-lead → githost/platform-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629853, actor_owner_id = 4 WHERE event_id = 175 AND number = 245 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/175' AND credit = 'ghost';
COMMIT;

-- event/176 on #284: plat-fetch → githost/plat-fetch
BEGIN;
UPDATE issue_events SET actor_id = 1099511629845, actor_owner_id = 4 WHERE event_id = 176 AND number = 284 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/176' AND credit = 'ghost';
COMMIT;

-- event/177 on #356: plat-d1 → githost/plat-d1
BEGIN;
UPDATE issue_events SET actor_id = 1099511629844, actor_owner_id = 4 WHERE event_id = 177 AND number = 356 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/177' AND credit = 'ghost';
COMMIT;

-- event/182 on #303: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 182 AND number = 303 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/182' AND credit = 'ghost';
COMMIT;

-- event/183 on #303: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 183 AND number = 303 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/183' AND credit = 'ghost';
COMMIT;

-- event/184 on #303: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 184 AND number = 303 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/184' AND credit = 'ghost';
COMMIT;

-- event/185 on #304: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 185 AND number = 304 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/185' AND credit = 'ghost';
COMMIT;

-- event/186 on #341: back-decided → githost/back-decided
BEGIN;
UPDATE issue_events SET actor_id = 1099511629827, actor_owner_id = 4 WHERE event_id = 186 AND number = 341 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/186' AND credit = 'ghost';
COMMIT;

-- event/187 on #341: back-decided → githost/back-decided
BEGIN;
UPDATE issue_events SET actor_id = 1099511629827, actor_owner_id = 4 WHERE event_id = 187 AND number = 341 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/187' AND credit = 'ghost';
COMMIT;

-- event/188 on #305: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 188 AND number = 305 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/188' AND credit = 'ghost';
COMMIT;

-- event/189 on #342: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 189 AND number = 342 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/189' AND credit = 'ghost';
COMMIT;

-- event/190 on #343: back-decided → githost/back-decided
BEGIN;
UPDATE issue_events SET actor_id = 1099511629827, actor_owner_id = 4 WHERE event_id = 190 AND number = 343 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/190' AND credit = 'ghost';
COMMIT;

-- event/191 on #343: back-decided → githost/back-decided
BEGIN;
UPDATE issue_events SET actor_id = 1099511629827, actor_owner_id = 4 WHERE event_id = 191 AND number = 343 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/191' AND credit = 'ghost';
COMMIT;

-- event/192 on #344: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 192 AND number = 344 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/192' AND credit = 'ghost';
COMMIT;

-- event/193 on #344: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 193 AND number = 344 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/193' AND credit = 'ghost';
COMMIT;

-- event/194 on #344: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 194 AND number = 344 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/194' AND credit = 'ghost';
COMMIT;

-- event/195 on #344: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 195 AND number = 344 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/195' AND credit = 'ghost';
COMMIT;

-- event/196 on #344: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 196 AND number = 344 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/196' AND credit = 'ghost';
COMMIT;

-- event/200 on #345: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 200 AND number = 345 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/200' AND credit = 'ghost';
COMMIT;

-- event/201 on #345: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 201 AND number = 345 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/201' AND credit = 'ghost';
COMMIT;

-- event/202 on #314: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 202 AND number = 314 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/202' AND credit = 'ghost';
COMMIT;

-- event/203 on #315: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 203 AND number = 315 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/203' AND credit = 'ghost';
COMMIT;

-- event/204 on #316: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 204 AND number = 316 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/204' AND credit = 'ghost';
COMMIT;

-- event/205 on #318: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 205 AND number = 318 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/205' AND credit = 'ghost';
COMMIT;

-- event/206 on #323: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 206 AND number = 323 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/206' AND credit = 'ghost';
COMMIT;

-- event/207 on #323: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 207 AND number = 323 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/207' AND credit = 'ghost';
COMMIT;

-- event/208 on #346: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 208 AND number = 346 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/208' AND credit = 'ghost';
COMMIT;

-- event/209 on #346: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 209 AND number = 346 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/209' AND credit = 'ghost';
COMMIT;

-- event/210 on #346: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 210 AND number = 346 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/210' AND credit = 'ghost';
COMMIT;

-- event/211 on #346: githost/sd-boardlag → githost/sd-boardlag
BEGIN;
UPDATE issue_events SET actor_id = 1099511629877, actor_owner_id = 4 WHERE event_id = 211 AND number = 346 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/211' AND credit = 'ghost';
COMMIT;

-- event/212 on #346: githost/sd-boardlag → githost/sd-boardlag
BEGIN;
UPDATE issue_events SET actor_id = 1099511629877, actor_owner_id = 4 WHERE event_id = 212 AND number = 346 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/212' AND credit = 'ghost';
COMMIT;

-- event/213 on #346: githost/sd-boardlag → githost/sd-boardlag
BEGIN;
UPDATE issue_events SET actor_id = 1099511629877, actor_owner_id = 4 WHERE event_id = 213 AND number = 346 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/213' AND credit = 'ghost';
COMMIT;

-- event/214 on #346: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 214 AND number = 346 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/214' AND credit = 'ghost';
COMMIT;

-- event/215 on #346: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 215 AND number = 346 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/215' AND credit = 'ghost';
COMMIT;

-- event/216 on #346: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 216 AND number = 346 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/216' AND credit = 'ghost';
COMMIT;

-- event/217 on #346: githost/selfhost-lead → githost/selfhost-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629864, actor_owner_id = 4 WHERE event_id = 217 AND number = 346 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/217' AND credit = 'ghost';
COMMIT;

-- event/225 on #330: selfhost-lead → githost/selfhost-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629864, actor_owner_id = 4 WHERE event_id = 225 AND number = 330 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/225' AND credit = 'ghost';
COMMIT;

-- event/226 on #347: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 226 AND number = 347 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/226' AND credit = 'ghost';
COMMIT;

-- event/227 on #347: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 227 AND number = 347 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/227' AND credit = 'ghost';
COMMIT;

-- event/228 on #347: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 228 AND number = 347 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/228' AND credit = 'ghost';
COMMIT;

-- event/229 on #347: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 229 AND number = 347 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/229' AND credit = 'ghost';
COMMIT;

-- event/230 on #347: githost/sd-deploywalk → githost/sd-deploywalk
BEGIN;
UPDATE issue_events SET actor_id = 1099511629878, actor_owner_id = 4 WHERE event_id = 230 AND number = 347 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/230' AND credit = 'ghost';
COMMIT;

-- event/231 on #347: githost/sd-deploywalk → githost/sd-deploywalk
BEGIN;
UPDATE issue_events SET actor_id = 1099511629878, actor_owner_id = 4 WHERE event_id = 231 AND number = 347 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/231' AND credit = 'ghost';
COMMIT;

-- event/232 on #347: githost/sd-deploywalk → githost/sd-deploywalk
BEGIN;
UPDATE issue_events SET actor_id = 1099511629878, actor_owner_id = 4 WHERE event_id = 232 AND number = 347 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/232' AND credit = 'ghost';
COMMIT;

-- event/233 on #347: githost/sd-deploywalk → githost/sd-deploywalk
BEGIN;
UPDATE issue_events SET actor_id = 1099511629878, actor_owner_id = 4 WHERE event_id = 233 AND number = 347 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/233' AND credit = 'ghost';
COMMIT;

-- event/234 on #347: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 234 AND number = 347 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/234' AND credit = 'ghost';
COMMIT;

-- event/235 on #347: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 235 AND number = 347 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/235' AND credit = 'ghost';
COMMIT;

-- event/236 on #347: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 236 AND number = 347 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/236' AND credit = 'ghost';
COMMIT;

-- event/237 on #347: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 237 AND number = 347 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/237' AND credit = 'ghost';
COMMIT;

-- event/242 on #347: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 242 AND number = 347 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/242' AND credit = 'ghost';
COMMIT;

-- event/243 on #347: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 243 AND number = 347 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/243' AND credit = 'ghost';
COMMIT;

-- event/244 on #347: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 244 AND number = 347 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/244' AND credit = 'ghost';
COMMIT;

-- event/245 on #347: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 245 AND number = 347 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/245' AND credit = 'ghost';
COMMIT;

-- event/246 on #331: selfhost-lead → githost/selfhost-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629864, actor_owner_id = 4 WHERE event_id = 246 AND number = 331 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/246' AND credit = 'ghost';
COMMIT;

-- event/247 on #332: selfhost-lead → githost/selfhost-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629864, actor_owner_id = 4 WHERE event_id = 247 AND number = 332 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/247' AND credit = 'ghost';
COMMIT;

-- event/248 on #337: selfhost-lead → githost/selfhost-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629864, actor_owner_id = 4 WHERE event_id = 248 AND number = 337 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/248' AND credit = 'ghost';
COMMIT;

-- event/249 on #337: selfhost-lead → githost/selfhost-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629864, actor_owner_id = 4 WHERE event_id = 249 AND number = 337 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/249' AND credit = 'ghost';
COMMIT;

-- event/250 on #337: selfhost-lead → githost/selfhost-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629864, actor_owner_id = 4 WHERE event_id = 250 AND number = 337 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/250' AND credit = 'ghost';
COMMIT;

-- event/251 on #348: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 251 AND number = 348 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/251' AND credit = 'ghost';
COMMIT;

-- event/252 on #348: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 252 AND number = 348 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/252' AND credit = 'ghost';
COMMIT;

-- event/253 on #348: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 253 AND number = 348 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/253' AND credit = 'ghost';
COMMIT;

-- event/254 on #348: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 254 AND number = 348 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/254' AND credit = 'ghost';
COMMIT;

-- event/255 on #348: githost/sd-restore → githost/sd-restore
BEGIN;
UPDATE issue_events SET actor_id = 1099511629879, actor_owner_id = 4 WHERE event_id = 255 AND number = 348 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/255' AND credit = 'ghost';
COMMIT;

-- event/256 on #348: githost/sd-restore → githost/sd-restore
BEGIN;
UPDATE issue_events SET actor_id = 1099511629879, actor_owner_id = 4 WHERE event_id = 256 AND number = 348 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/256' AND credit = 'ghost';
COMMIT;

-- event/257 on #348: githost/sd-restore → githost/sd-restore
BEGIN;
UPDATE issue_events SET actor_id = 1099511629879, actor_owner_id = 4 WHERE event_id = 257 AND number = 348 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/257' AND credit = 'ghost';
COMMIT;

-- event/258 on #348: githost/sd-restore → githost/sd-restore
BEGIN;
UPDATE issue_events SET actor_id = 1099511629879, actor_owner_id = 4 WHERE event_id = 258 AND number = 348 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/258' AND credit = 'ghost';
COMMIT;

-- event/259 on #348: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 259 AND number = 348 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/259' AND credit = 'ghost';
COMMIT;

-- event/260 on #348: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 260 AND number = 348 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/260' AND credit = 'ghost';
COMMIT;

-- event/261 on #348: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 261 AND number = 348 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/261' AND credit = 'ghost';
COMMIT;

-- event/262 on #348: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 262 AND number = 348 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/262' AND credit = 'ghost';
COMMIT;

-- event/267 on #348: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 267 AND number = 348 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/267' AND credit = 'ghost';
COMMIT;

-- event/268 on #348: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 268 AND number = 348 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/268' AND credit = 'ghost';
COMMIT;

-- event/269 on #348: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 269 AND number = 348 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/269' AND credit = 'ghost';
COMMIT;

-- event/270 on #348: githost/sh-sysdog → githost/sh-sysdog
BEGIN;
UPDATE issue_events SET actor_id = 1099511629866, actor_owner_id = 4 WHERE event_id = 270 AND number = 348 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/270' AND credit = 'ghost';
COMMIT;

-- event/271 on #338: selfhost-lead → githost/selfhost-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629864, actor_owner_id = 4 WHERE event_id = 271 AND number = 338 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/271' AND credit = 'ghost';
COMMIT;

-- event/272 on #359: githost/selfhost-lead → githost/selfhost-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629864, actor_owner_id = 4 WHERE event_id = 272 AND number = 359 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/272' AND credit = 'ghost';
COMMIT;

-- event/32 on #383: githost/design-head → githost/design-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629832, actor_owner_id = 4 WHERE event_id = 32 AND number = 383 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/32' AND credit = 'ghost';
COMMIT;

-- event/33 on #383: githost/design-head → githost/design-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629832, actor_owner_id = 4 WHERE event_id = 33 AND number = 383 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/33' AND credit = 'ghost';
COMMIT;

-- event/38 on #384: githost/design-head → githost/design-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629832, actor_owner_id = 4 WHERE event_id = 38 AND number = 384 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/38' AND credit = 'ghost';
COMMIT;

-- event/39 on #370: githost/hooks-work → githost/hooks-work
BEGIN;
UPDATE issue_events SET actor_id = 1099511629978, actor_owner_id = 4 WHERE event_id = 39 AND number = 370 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/39' AND credit = 'ghost';
COMMIT;

-- event/40 on #361: githost/hooks-lead → githost/hooks-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629835, actor_owner_id = 4 WHERE event_id = 40 AND number = 361 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/40' AND credit = 'ghost';
COMMIT;

-- event/41 on #368: githost/hooks-flows → githost/hooks-flows
BEGIN;
UPDATE issue_events SET actor_id = 1099511629977, actor_owner_id = 4 WHERE event_id = 41 AND number = 368 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/41' AND credit = 'ghost';
COMMIT;

-- event/42 on #360: githost/hooks-work → githost/hooks-work
BEGIN;
UPDATE issue_events SET actor_id = 1099511629978, actor_owner_id = 4 WHERE event_id = 42 AND number = 360 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/42' AND credit = 'ghost';
COMMIT;

-- event/43 on #369: githost/hooks-lead → githost/hooks-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629835, actor_owner_id = 4 WHERE event_id = 43 AND number = 369 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/43' AND credit = 'ghost';
COMMIT;

-- event/44 on #378: githost/keys-lead → githost/keys-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629838, actor_owner_id = 4 WHERE event_id = 44 AND number = 378 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/44' AND credit = 'ghost';
COMMIT;

-- event/45 on #378: githost/keys-lead → githost/keys-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629838, actor_owner_id = 4 WHERE event_id = 45 AND number = 378 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/45' AND credit = 'ghost';
COMMIT;

-- event/46 on #375: githost/selfhost-lead → githost/selfhost-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629864, actor_owner_id = 4 WHERE event_id = 46 AND number = 375 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/46' AND credit = 'ghost';
COMMIT;

-- event/47 on #375: githost/selfhost-lead → githost/selfhost-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629864, actor_owner_id = 4 WHERE event_id = 47 AND number = 375 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/47' AND credit = 'ghost';
COMMIT;

-- event/48 on #375: githost/selfhost-lead → githost/selfhost-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629864, actor_owner_id = 4 WHERE event_id = 48 AND number = 375 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/48' AND credit = 'ghost';
COMMIT;

-- event/49 on #375: githost/selfhost-lead → githost/selfhost-lead
BEGIN;
UPDATE issue_events SET actor_id = 1099511629864, actor_owner_id = 4 WHERE event_id = 49 AND number = 375 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/49' AND credit = 'ghost';
COMMIT;

-- event/5 on #387: githost/product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 5 AND number = 387 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/5' AND credit = 'ghost';
COMMIT;

-- event/50 on #311: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 50 AND number = 311 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/50' AND credit = 'ghost';
COMMIT;

-- event/51 on #311: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 51 AND number = 311 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/51' AND credit = 'ghost';
COMMIT;

-- event/52 on #311: product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 52 AND number = 311 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/52' AND credit = 'ghost';
COMMIT;

-- event/7 on #386: githost/product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 7 AND number = 386 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/7' AND credit = 'ghost';
COMMIT;

-- event/8 on #386: githost/product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 8 AND number = 386 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/8' AND credit = 'ghost';
COMMIT;

-- event/9 on #386: githost/product-head → githost/product-head
BEGIN;
UPDATE issue_events SET actor_id = 1099511629856, actor_owner_id = 4 WHERE event_id = 9 AND number = 386 AND COALESCE(actor_id, 0) = 0;
UPDATE issue_import_credits SET credit = 'placeholder' WHERE part = 'event/9' AND credit = 'ghost';
COMMIT;
