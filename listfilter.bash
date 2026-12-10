#!/bin/bash

query="$1"
obsidian_json="${obsidian_json_path:-$HOME/Library/Application Support/obsidian/obsidian.json}"

/usr/bin/osascript -l JavaScript - "$query" "$obsidian_json" "$HOME" <<'EOF'
ObjC.import("Foundation");

function run(argv) {
  const rawQuery = argv[0] || "";
  const configPath = argv[1] || "";
  const homeDir = argv[2] || "";
  const query = rawQuery.trim().normalize("NFC").toLowerCase();

  const makeNotice = (title, subtitle) =>
    JSON.stringify({
      items: [{ title, subtitle, valid: false }],
    });

  const fm = $.NSFileManager.defaultManager;
  if (!configPath || !fm.fileExistsAtPath($(configPath))) {
    return makeNotice(
      "Obsidian 설정 파일을 찾을 수 없습니다",
      "Obsidian을 한 번 이상 실행해 볼트를 등록해 주세요."
    );
  }

  const content = $.NSString.stringWithContentsOfFileEncodingError(
    $(configPath),
    $.NSUTF8StringEncoding,
    null
  );

  if (!content || content.isNil()) {
    return makeNotice(
      "Obsidian 설정 파일을 읽을 수 없습니다",
      configPath
    );
  }

  let data;
  try {
    data = JSON.parse(ObjC.unwrap(content));
  } catch (e) {
    return makeNotice(
      "Obsidian 설정 파일(JSON) 파싱에 실패했습니다",
      String(e)
    );
  }

  const vaultsObj = data && data.vaults && typeof data.vaults === "object" ? data.vaults : {};
  const vaults = Object.keys(vaultsObj)
    .map((id) => {
      const entry = vaultsObj[id];
      if (!entry || typeof entry.path !== "string" || !entry.path.trim()) {
        return null;
      }
      const cleanPath = entry.path.replace(/\/+$/, "");
      const parts = cleanPath.split("/");
      const rawName = parts[parts.length - 1] || cleanPath;
      const name = rawName.normalize("NFC");
      const cleanHome = homeDir.replace(/\/+$/, "");
      const displayPath = (
        cleanHome && (cleanPath === cleanHome || cleanPath.startsWith(cleanHome + "/"))
          ? "~" + cleanPath.slice(cleanHome.length)
          : cleanPath
      ).normalize("NFC");
      const ts = typeof entry.ts === "number" ? entry.ts : 0;

      return { id, name, displayPath, ts };
    })
    .filter(Boolean)
    .sort((a, b) => b.ts - a.ts || a.name.localeCompare(b.name));

  if (vaults.length === 0) {
    return makeNotice(
      "등록된 Obsidian 볼트가 없습니다",
      "Obsidian에서 볼트를 먼저 생성하거나 열어 주세요."
    );
  }

  const filtered = vaults.filter(
    (v) => !query || v.name.toLowerCase().includes(query)
  );

  if (filtered.length === 0) {
    return makeNotice(
      "일치하는 볼트가 없습니다",
      "검색어: " + rawQuery.trim()
    );
  }

  const items = filtered.map((v) => ({
    uid: v.id,
    title: v.name,
    subtitle: v.displayPath,
    arg: v.id,
    autocomplete: v.name,
  }));

  return JSON.stringify({ items });
}
EOF
