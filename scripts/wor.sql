-- Copies of the compound-PK tables as WITHOUT ROWID, with their secondary indexes; dbstat compares.
ATTACH 'file:/tmp/w/seforim.db?mode=ro' AS src;
PRAGMA page_size=16384;
CREATE TABLE link_anchor (linkId INTEGER NOT NULL, side INTEGER NOT NULL DEFAULT 0, charStart INTEGER NOT NULL, charEnd INTEGER, label TEXT, PRIMARY KEY (linkId, side, charStart)) WITHOUT ROWID;
INSERT INTO link_anchor SELECT linkId, side, charStart, charEnd, label FROM src.link_anchor ORDER BY linkId, side, charStart;
CREATE TABLE link_range (linkId INTEGER NOT NULL, side INTEGER NOT NULL, endLineId INTEGER NOT NULL, endLineIndex INTEGER NOT NULL, PRIMARY KEY (linkId, side)) WITHOUT ROWID;
INSERT INTO link_range SELECT linkId, side, endLineId, endLineIndex FROM src.link_range ORDER BY linkId, side;
CREATE INDEX idx_link_range_end_line ON link_range(endLineId);
CREATE TABLE link_coverage (lineId INTEGER NOT NULL, linkId INTEGER NOT NULL, side INTEGER NOT NULL, PRIMARY KEY (lineId, linkId, side)) WITHOUT ROWID;
INSERT INTO link_coverage SELECT lineId, linkId, side FROM src.link_coverage ORDER BY lineId, linkId, side;
CREATE INDEX idx_link_coverage_link ON link_coverage(linkId);
CREATE TABLE line_alt_toc (lineId INTEGER NOT NULL, structureId INTEGER NOT NULL, altTocEntryId INTEGER NOT NULL, PRIMARY KEY (lineId, structureId)) WITHOUT ROWID;
INSERT INTO line_alt_toc SELECT lineId, structureId, altTocEntryId FROM src.line_alt_toc ORDER BY lineId, structureId;
CREATE INDEX idx_line_alt_toc_entry ON line_alt_toc(altTocEntryId);
CREATE INDEX idx_line_alt_toc_structure ON line_alt_toc(structureId);
CREATE TABLE version_line (versionId INTEGER NOT NULL, lineId INTEGER NOT NULL, content TEXT, charCount INTEGER NOT NULL DEFAULT 0, PRIMARY KEY (versionId, lineId)) WITHOUT ROWID;
INSERT INTO version_line SELECT versionId, lineId, content, charCount FROM src.version_line ORDER BY versionId, lineId;
CREATE INDEX idx_version_line_line ON version_line(lineId);
