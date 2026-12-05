# Module: rep_branchs.pbd

**Source file:** D:\mam\builds\unified\rep_branchs.pbd
**Source folder:** future Elshamy\future25
**Last write:** 2012-06-07
**Size:** 0.22 MB (229376 bytes)
**SHA-256 prefix:** 89e03ebdc2dc
**Copies across build folders:** 5 (variants: 1)

> **Heuristic extraction.** This document was generated from printable strings
> found inside the compiled `.pbd` library. Object names may come from DataWindow
> definitions, comments, or string literals - not only from proven object definitions.
> P-code bodies (script logic) are **not** decodable with the tools available here.
> Treat every name below as a **candidate**, not a proven definition.

## Objects

### Window (10)

- `w_cus` (occurrences: 4)
- `w_encrypte_decrypte` (occurrences: 7)
- `w_encrypte_decrypte_test` (occurrences: 4)
- `w_max_of_serls_itm_mas` (occurrences: 4)
- `w_mean` (occurrences: 4)
- `w_msg` (occurrences: 12)
- `w_parent` (occurrences: 1)
- `w_run_scripts` (occurrences: 7)
- `w_run_scripts_support` (occurrences: 3)
- `w_run_scripts_support_25` (occurrences: 7)

### DataWindow (2)

- `d_logon` (occurrences: 1)
- `d_logon25` (occurrences: 2)

### UserObject (2)

- `uo_botton` (occurrences: 4)
- `uo_dw` (occurrences: 8)

### NVO (2)

- `n_appmanager` (occurrences: 7)
- `n_ds` (occurrences: 7)

## User Events

No user events extracted.
## Screens (Windows)

| Window | Type | Flags | Libraries |
|---|---|---|---|
| w_cus | Form |  | rep_branchs.pbd |
| w_encrypte_decrypte | Form |  | rep_branchs.pbd |
| w_encrypte_decrypte_test | Form |  | rep_branchs.pbd |
| w_max_of_serls_itm_mas | Form |  | rep_branchs.pbd |
| w_mean | Form |  | rep_branchs.pbd |
| w_msg | Form |  | rep_branchs.pbd |
| w_parent | Form |  | common.pbd; inv_r1.pbd; inv_r5.pbd; inv_r5RADY.pbd; inv_r6.pbd; pay_r3.pbd; pur_r2.pbd; rep_branchs.pbd |
| w_run_scripts | Form |  | rep_branchs.pbd |
| w_run_scripts_support | Form |  | rep_branchs.pbd |
| w_run_scripts_support_25 | Form |  | rep_branchs.pbd |

## Menus

No menus classified to this module.
## SQL Literals (sample)

- Kind: `update` | Offset: `83793` | `update serials set last_serial =( select max ( itm_serial ) from item_master ) where table_name ='item_master' 5J messagâ€¦`

## UI Text Candidates (sample)

- `ALTER TABLE food ADD x1 integer NOT NULL`
- `ALTER TABLE food ADD x2 integer NULL`
- `Buffer Size :`
- `BY encrypted 0x5C0DB69D03659BF4DDDF89933B68EC804F75DF5C8018613AB5891A5BA3924AE55FE1F08A`
- `Chose & Run`
- `Comic Sans MS`
- `Create in Open_sle_4`
- `CREATE TABLE foad`
- `decrypte and encrypte files`
- `decrypte the encrypte file`
- `Drive Number :`
- `entere the data plsssss`
- `For more information, please visit`
- `GRANT CONNECT TO DBA IDENTIFIED BY '`
- `GRANT CONNECT TO DBA IDENTIFIED BY ENCRYPTED \xAC\x56\x8F\xEC\xDB\x8F\x6C\x3C\x04\xB6\xD1\xE8\x98\x7E\x5B\xE0\xAD\x03\x0D\x2F\xB4\x43\xED\xC`
- `GRANT CONNECT TO DBA IDENTIFIED BY encrypted 0x5C0DB69D03659BF4DDDF89933B68EC804F75DF5C8018613AB5891A5BA3924AE55FE1F08A`
- `grant connect to DBA identified by encrypted 0xAC568FECDB8F6C3C04B6D1E8987E5BE0AD030D2FB443EDC3AA52A4513692CB7D58BD3874`
- `Model Number :`
- `No 1 more ....`
- `output encrypte file`
- _â€¦and 12 more_

## Business Rule / Message Candidates (sample)

No rule/message candidates extracted.
---

Generated from D:\mam\builds\unified\rep_branchs.pbd using heuristic string extraction.
See D:\mam\migration\14-unified-build-specification.md for the merge method and scope register.
