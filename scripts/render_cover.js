const fs = require("fs/promises");
const path = require("path");

const root = path.resolve(__dirname, "..");
const fontDir = path.join(root, "assets", "fonts");
const input = process.argv[2]
  ? path.resolve(process.argv[2])
  : path.join(root, "assets", "cover", "cover.svg");
const output = process.argv[3]
  ? path.resolve(process.argv[3])
  : path.join(root, "assets", "cover", "cover.png");

async function configureFonts() {
  const cacheDir = path.join(fontDir, ".cache");
  const fontConfig = path.join(fontDir, "fonts.conf");

  await fs.mkdir(cacheDir, { recursive: true });
  await fs.writeFile(
    fontConfig,
    `<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
<fontconfig>
  <dir>${fontDir}</dir>
  <cachedir>${cacheDir}</cachedir>
  <match target="pattern">
    <test qual="any" name="family"><string>sans-serif</string></test>
    <edit name="family" mode="prepend" binding="strong"><string>Noto Sans CJK TC</string></edit>
  </match>
</fontconfig>
`,
    "utf8"
  );

  process.env.FONTCONFIG_FILE = fontConfig;
  process.env.FONTCONFIG_PATH = fontDir;
}

async function main() {
  await configureFonts();
  const sharp = require("sharp");

  await fs.mkdir(path.dirname(output), { recursive: true });

  await sharp(input, {
    density: 216,
    unlimited: true,
  })
    .resize(1600, 2400, {
      fit: "fill",
    })
    .png({
      compressionLevel: 9,
      adaptiveFiltering: true,
    })
    .toFile(output);

  console.log(`Cover PNG written to ${output}`);
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});
